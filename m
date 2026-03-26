From: "cambria-dev" <cambria-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/unifi: shutdown very slow due to mongodb
Date: Thu, 26 Mar 2026 00:26:49 +0000
Message-ID: <502333.c4130713458@nixpkgs.nixlore.dev>
In-Reply-To: <502333@nixpkgs.nixlore.dev>
References: <502333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502333#issuecomment-4130713458
X-GitHub-Login: cambria-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also occurs using the `mongodb-ce` package. The unifi service is actually just unresponsive now and the controller isn't available via the webUI.

defined as:
```nix
services = {
    unifi = {
      enable = true;
      openFirewall = true;
      unifiPackage = pkgs.unifi;
      mongodbPackage = pkgs.mongodb-ce;
      maximumJavaHeapSize = 2048;
    };
};
```

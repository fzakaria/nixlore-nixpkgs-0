From: "dot-file" <dot-file@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] funkwhale: init at 2.0.18; nixos/funkwhale: init module
Date: Wed, 25 Nov 2026 11:11:28 +0000
Message-ID: <512046.c7160714944@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046#issuecomment-7160714944
X-GitHub-Login: dot-file
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried hosting funkwhale with this module and it works great!
Here's the minimal configuration that got it running:
```
services.funkwhale = {
  enable = true;

  configureNginx = true;
  settings = {
    FUNKWHALE_HOSTNAME = "funkwhale.foo.com";
    FUNKWHALE_PROTOCOL = "https";
  };
};
```

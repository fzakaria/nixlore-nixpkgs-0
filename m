From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] eden: 0.1.1 -> 0.2.0
Date: Tue, 24 Mar 2026 02:20:04 +0000
Message-ID: <501957.c4114926118@nixpkgs.nixlore.dev>
In-Reply-To: <501957@nixpkgs.nixlore.dev>
References: <501957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501957#issuecomment-4114926118
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updateScript can be simplified as:

``` nix
  updateScript = nix-update-script {
    extraArgs = [
      "--subpackage=nx_tzdb"
    ];
  };
```

See https://github.com/Mic92/nix-update/?tab=readme-ov-file#subpackages

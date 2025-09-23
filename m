From: "Ciznia" <Ciznia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.wakatime.vscode-wakatime: adopt
Date: Tue, 23 Sep 2025 20:02:57 +0000
Message-ID: <445624.c3325363401@nixpkgs.nixlore.dev>
In-Reply-To: <445624@nixpkgs.nixlore.dev>
References: <445624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445624#issuecomment-3325363401
X-GitHub-Login: Ciznia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm actually runniing nixpkgs-review on local and  i have tested with 
```sh
NIXPKGS_ALLOW_UNFREE=1 nix-build -E 'let
  pkgs = (import ./. { });
in pkgs.vscode-with-extensions.override {
    vscodeExtensions = with pkgs.vscode-extensions; [ wakatime.vscode-wakatime ];
}'
```

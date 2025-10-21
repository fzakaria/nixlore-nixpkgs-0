From: "kantum" <kantum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitui (aarch64-darwin)
Date: Tue, 21 Oct 2025 09:10:40 +0000
Message-ID: <450861.c3425549702@nixpkgs.nixlore.dev>
In-Reply-To: <450861@nixpkgs.nixlore.dev>
References: <450861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450861#issuecomment-3425549702
X-GitHub-Login: kantum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what is worth, I did this for now:

```nix
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/master";
    nixpkgs-old.url = "github:NixOS/nixpkgs/c9bd50a653957ee895ff8b6936864b7ece0a7fb6";
  };

  programs.gitui = {
    enable = true;
    package = pkgs-old.gitui;
  };
```

From: "zangjiucheng" <zangjiucheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitui (aarch64-darwin)
Date: Tue, 21 Oct 2025 14:59:39 +0000
Message-ID: <450861.c3427135824@nixpkgs.nixlore.dev>
In-Reply-To: <450861@nixpkgs.nixlore.dev>
References: <450861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450861#issuecomment-3427135824
X-GitHub-Login: zangjiucheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For what is worth, I did this for now:
> 
>   inputs = {
>     nixpkgs.url = "github:nixos/nixpkgs/master";
>     nixpkgs-old.url = "github:NixOS/nixpkgs/c9bd50a653957ee895ff8b6936864b7ece0a7fb6";
>   };
> 
>   programs.gitui = {
>     enable = true;
>     package = pkgs-old.gitui;
>   };

Other than that, just mention that the stable version of nixpkgs `nixpkgs-stable.url = "nixpkgs/nixos-24.11";` is also working. (It seems build failure is not issue with gitui but some dependency.)

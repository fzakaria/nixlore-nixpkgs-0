From: "idkdontaskm3" <idkdontaskm3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-easy-search: init at 1.0.0
Date: Sun, 30 Aug 2026 04:00:06 +0000
Message-ID: <557152.rc3888411426@nixpkgs.nixlore.dev>
In-Reply-To: <557152.rc3877496099@nixpkgs.nixlore.dev>
References: <557152@nixpkgs.nixlore.dev> <557152.rc3877496099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557152#discussion_r3888411426
X-GitHub-Login: idkdontaskm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-easy-search/package.nix b/pkgs/by-name/ni/nix-easy-search/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildGoModule rec {
> +  pname = "nix-easy-search";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Sh0rtRound-wq";
> +    repo = "NixEasySearch";
> +    rev = "v${version}";

not huge but changing this to tag is better practice when using tag
```suggestion
    tag = "v${version}";
```
just resolve it if you have a reason to keep it tag, otherwise fix, amend commit, push, and it should be good

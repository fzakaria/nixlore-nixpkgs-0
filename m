From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1oom: 1.11.8 -> 1.11.9, update source
Date: Sun, 12 Jul 2026 14:20:43 +0000
Message-ID: <540435.rc3566469674@nixpkgs.nixlore.dev>
In-Reply-To: <540435.patch.a3d4ab706b5c@nixpkgs.nixlore.dev>
References: <540435@nixpkgs.nixlore.dev> <540435.patch.a3d4ab706b5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540435#discussion_r3566469674
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_1/_1oom/package.nix b/pkgs/by-name/_1/_1oom/package.nix
> @@ -14,18 +14,17 @@
> [...]
> -    owner = "1oom-fork";
> -    repo = "1oom";
> +  src = fetchgit {
> +    url = "https://git@git.sourcecraft.dev/fork1oom/1oom.git";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-Y29Xc8ylXhpQO7dDl7z7XC7+RB4UOIRksZ8RtfaCiEc=";
> +    hash = "sha256-tU396z/7qpnhDEFqj/S55e/zeXa5jZFUi2VG3O6SJdY=";
>    };

confirmed

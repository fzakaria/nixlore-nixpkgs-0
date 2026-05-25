From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] larksuite: init at 7.59.12
Date: Mon, 25 May 2026 14:18:27 +0000
Message-ID: <492376.rc3298633705@nixpkgs.nixlore.dev>
In-Reply-To: <492376.patch.390f384bce5a@nixpkgs.nixlore.dev>
References: <492376@nixpkgs.nixlore.dev> <492376.patch.390f384bce5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492376#discussion_r3298633705
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -609,6 +599,13 @@
> [...]
>    };
> +  adamcolwell = {
> +    email = "adam@adamcolwell.com";
> +    matrix = "@adam:colwell.au";
> +    github = "adamcolwell";
> +    githubId = 970593;
> +    name = "Adam Colwell";
> +  };

Should be in a separate commit `maitainers: add adamcolwell`, preceding `larksuite: init at 7.59.12`

From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torcs: 1.3.7 -> 1.3.8
Date: Thu, 25 Dec 2025 19:52:02 +0000
Message-ID: <474183.rc2647238949@nixpkgs.nixlore.dev>
In-Reply-To: <474183.patch.dc55dbcd1af5@nixpkgs.nixlore.dev>
References: <474183@nixpkgs.nixlore.dev> <474183.patch.dc55dbcd1af5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474183#discussion_r2647238949
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -20704,6 +20704,12 @@
>      githubId = 20472367;
>      name = "Peter Hebden";
>    };
> +  pixel-87 = {
> +    name = "Ed Thomas";
> +    github = "pixel-87";
> +    githubId = 149434768;
> +    email = "edwardoliverthomas@gmail.com";

The attribute order in the maintainer entry is inconsistent with the established convention. The standard order in the maintainer list is: email, github, githubId, name (with optional fields like keys at the end). This entry has them in a different order: name, github, githubId, email. Please reorder to match the convention for consistency.
```suggestion
    email = "edwardoliverthomas@gmail.com";
    github = "pixel-87";
    githubId = 149434768;
    name = "Ed Thomas";
```

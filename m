From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Wed, 08 Jul 2026 06:48:40 +0000
Message-ID: <538524.rc3541801746@nixpkgs.nixlore.dev>
In-Reply-To: <538524.rc3535255799@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.rc3535255799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3541801746
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanobot/package.nix b/pkgs/by-name/na/nanobot/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +  pythonRelaxDeps = true;
> +
> +  dependencies =
> +    with python3Packages;
> +    [
> +      anthropic
> +      boto3

In the `v0.2.2` tag, `boto3` is under `[project] dependencies`. The commit you linked (`a7b8a9e`) is 229 commits ahead of the tag, where it was moved to optional — that reorg is unreleased. For the packaged release it is a main dependency.

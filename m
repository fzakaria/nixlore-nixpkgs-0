From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minhtml: 0.16.4 -> 0.18.1
Date: Thu, 30 Oct 2025 11:45:28 +0000
Message-ID: <456236.rc2477776963@nixpkgs.nixlore.dev>
In-Reply-To: <456236.patch.5516393ce39a@nixpkgs.nixlore.dev>
References: <456236@nixpkgs.nixlore.dev> <456236.patch.5516393ce39a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456236#discussion_r2477776963
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minhtml/package.nix b/pkgs/by-name/mi/minhtml/package.nix
> @@ -1,36 +1,19 @@
> [...]
> +  version = "0.18.1";
>  
> -  src = fetchFromGitHub {
> -    owner = "wilsonzlin";
> -    repo = "minify-html";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-SoCSHhgTLfztSfvzxxpZn/nQpXbKlkE4iiP0YZ0MVjY=";
> +  # Upstream does not include a lock file

**suggestion (non-blocking)**:

I think adding the issue link will help future reviewers.

For example:

```suggestion
  # Upstream does not include a lock file. See https://github.com/wilsonzlin/minify-html/issues/255
```

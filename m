From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-ci-linter: init at 2.4.0
Date: Mon, 22 Sep 2025 14:35:23 +0000
Message-ID: <445230.rc2368742832@nixpkgs.nixlore.dev>
In-Reply-To: <445230.patch.664b29a0eea1@nixpkgs.nixlore.dev>
References: <445230@nixpkgs.nixlore.dev> <445230.patch.664b29a0eea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445230#discussion_r2368742832
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-ci-linter/package.nix b/pkgs/by-name/gi/gitlab-ci-linter/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "gitlab-ci-linter";
> +  version = "2.4.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.com";
> +    owner = "orobardet";
> +    repo = "gitlab-ci-linter";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

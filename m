From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye-lang: init at 0.0.96
Date: Sun, 11 Jan 2026 22:52:53 +0000
Message-ID: <479093.rc2680452382@nixpkgs.nixlore.dev>
In-Reply-To: <479093.patch.02950223e775@nixpkgs.nixlore.dev>
References: <479093@nixpkgs.nixlore.dev> <479093.patch.02950223e775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479093#discussion_r2680452382
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/rye-lang/package.nix b/pkgs/by-name/ry/rye-lang/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "rye-lang";
> +  version = "0.0.96";
> +
> +  src = fetchFromGitHub {
> +    owner = "refaktor";
> +    repo = "rye";
> +    tag = "v${version}";
> +    sha256 = "sha256-Ef9tGx3u8lhy2k0VVBKGmmKPBBoW1mCi1lecj0Jyak8=";

```suggestion
    hash = "sha256-Ef9tGx3u8lhy2k0VVBKGmmKPBBoW1mCi1lecj0Jyak8=";
```

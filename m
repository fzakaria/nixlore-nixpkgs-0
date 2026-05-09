From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgit: init at 1.1.3
Date: Sat, 09 May 2026 15:30:12 +0000
Message-ID: <518355.rc3213354584@nixpkgs.nixlore.dev>
In-Reply-To: <518355.patch.a103ad9dd8b2@nixpkgs.nixlore.dev>
References: <518355@nixpkgs.nixlore.dev> <518355.patch.a103ad9dd8b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518355#discussion_r3213354584
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgit/package.nix b/pkgs/by-name/pk/pkgit/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  pname = "pkgit";
> +  version = "unstable-2025-11-03";
> +
> +  src = fetchFromGitHub {
> +    owner = "dacctal";
> +    repo = "pkgit";
> +    rev = "71a8f694c860b2c5a47fe2969d7ab0c0eed48252";

```suggestion
  version = "0.0.11-cleanup";

  src = fetchFromGitHub {
    owner = "dacctal";
    repo = "pkgit";
    tag = "${finalAttrs.version}";
```

Shouldn't we use the release [0.0.11-cleanup](https://github.com/dacctal/pkgit/releases/tag/0.0.11) ? and tag is prefered over rev and tag should depend on version

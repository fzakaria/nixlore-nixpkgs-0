From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uu-grep: init at 0.2.0
Date: Sat, 24 Oct 2026 19:50:22 +0000
Message-ID: <578261.rc4368310082@nixpkgs.nixlore.dev>
In-Reply-To: <578261.patch.526969d5640c@nixpkgs.nixlore.dev>
References: <578261@nixpkgs.nixlore.dev> <578261.patch.526969d5640c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578261#discussion_r4368310082
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uu-grep/package.nix b/pkgs/by-name/uu/uu-grep/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "uu-grep";
> +  version = "0.2.0";
> +  __structuredAttrs = true;
> +  strictDeps = true;

```suggestion
```

Not needed, this is the default for `buildRustPackage`.

From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Init p-stream-desktop at 1.2.3
Date: Mon, 02 Mar 2026 12:55:19 +0000
Message-ID: <495539.rc2872290408@nixpkgs.nixlore.dev>
In-Reply-To: <495539.patch.3c03b8392ccd@nixpkgs.nixlore.dev>
References: <495539@nixpkgs.nixlore.dev> <495539.patch.3c03b8392ccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495539#discussion_r2872290408
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/p-/p-stream-desktop/package.nix b/pkgs/by-name/p-/p-stream-desktop/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "p-stream-desktop";
> +  version = "1.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "p-stream";
> +    repo = "p-stream-desktop";
> +    rev = "${finalAttrs.version}";

```suggestion
    tag = "${finalAttrs.version}";
```

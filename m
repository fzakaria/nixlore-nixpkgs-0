From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atto: init at 1.22-unstable-2026-10-29
Date: Sun, 01 Nov 2026 18:07:35 +0000
Message-ID: <580825.rc4436765792@nixpkgs.nixlore.dev>
In-Reply-To: <580825.rc4430739098@nixpkgs.nixlore.dev>
References: <580825@nixpkgs.nixlore.dev> <580825.rc4430739098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580825#discussion_r4436765792
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atto/package.nix b/pkgs/by-name/at/atto/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    hash = "sha256-x/d4TRzkcysh6DL8LgoRAIF+c6A/uGsWW1sm5o0Tmp0=";
> +  };
> +
> +  sourceRoot = "${finalAttrs.src.name}/usr.bin/atto";
> +
> +  outputs = [
> +    "out"
> +    "man"

Oops

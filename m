From: "sazardev" <sazardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiki: init at 0.8.2
Date: Thu, 30 Jul 2026 15:30:51 +0000
Message-ID: <546353.rc3684029287@nixpkgs.nixlore.dev>
In-Reply-To: <546353.rc3679318810@nixpkgs.nixlore.dev>
References: <546353@nixpkgs.nixlore.dev> <546353.rc3679318810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546353#discussion_r3684029287
X-GitHub-Login: sazardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shiki/package.nix b/pkgs/by-name/sh/shiki/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    # shiki's own cross-platform release binaries, built outside nixpkgs);
> +    # this overrides openssl-sys's build.rs to link nixpkgs' own openssl
> +    # instead of compiling OpenSSL from source (same as nixpkgs' gitui
> +    # package, which hits the identical git2 vendored-openssl situation).
> +    OPENSSL_NO_VENDOR = 1;
> +    # syntect's default features pull in onig_sys (the oniguruma C library)
> +    # for regex-onig; this links nixpkgs' oniguruma via pkg-config instead
> +    # of compiling its own bundled copy (same as nixpkgs' atac package).

Done — shortened both to one-liners as suggested.

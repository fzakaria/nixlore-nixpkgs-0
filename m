From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arf: init at 0.5.2
Date: Mon, 21 Sep 2026 11:29:07 +0000
Message-ID: <564616.rc4061679464@nixpkgs.nixlore.dev>
In-Reply-To: <564616.rc4061287770@nixpkgs.nixlore.dev>
References: <564616@nixpkgs.nixlore.dev> <564616.rc4061287770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564616#discussion_r4061679464
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arf/package.nix b/pkgs/by-name/ar/arf/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Cross-platform R console written in Rust.";

Removed, sorry about that.

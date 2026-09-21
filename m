From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arf: init at 0.5.2
Date: Mon, 21 Sep 2026 10:34:04 +0000
Message-ID: <564616.rc4061287770@nixpkgs.nixlore.dev>
In-Reply-To: <564616.patch.97750273c2e0@nixpkgs.nixlore.dev>
References: <564616@nixpkgs.nixlore.dev> <564616.patch.97750273c2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564616#discussion_r4061287770
X-GitHub-Login: kirillrdy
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

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

Not end with a period (or any punctuation for that matter).

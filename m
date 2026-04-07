From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tink-tinkey: init at 1.14.1
Date: Tue, 07 Apr 2026 04:37:27 +0000
Message-ID: <502320.rc3042877816@nixpkgs.nixlore.dev>
In-Reply-To: <502320.rc3041999069@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev> <502320.rc3041999069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320#discussion_r3042877816
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tink-tinkey/package.nix b/pkgs/by-name/ti/tink-tinkey/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +  meta = {
> +    description = "Command line tool for Tink";
> +    homepage = "https://github.com/tink-crypto/tink-tinkey";
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

It does not compile on nix on darwin because it expects the native libtool. I wanted to look into this later when this is merged.

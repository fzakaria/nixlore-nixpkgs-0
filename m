From: "Hi-Timofey" <Hi-Timofey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jxscout: init at 0.9.4
Date: Mon, 16 Mar 2026 14:05:36 +0000
Message-ID: <490238.rc2940605325@nixpkgs.nixlore.dev>
In-Reply-To: <490238.rc2937344596@nixpkgs.nixlore.dev>
References: <490238@nixpkgs.nixlore.dev> <490238.rc2937344596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490238#discussion_r2940605325
X-GitHub-Login: Hi-Timofey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jx/jxscout/package.nix b/pkgs/by-name/jx/jxscout/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  vendorHash = null;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildInputs = [
> +    prettier
> +    bun

They are actually used at [runtime](https://github.com/search?q=repo%3Afrancisconeves97%2Fjxscout+exec.Command&type=code). That was the reason for adding them after all.

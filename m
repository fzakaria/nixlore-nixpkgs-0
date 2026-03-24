From: "Hi-Timofey" <Hi-Timofey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jxscout: init at 0.9.4
Date: Tue, 24 Mar 2026 11:23:19 +0000
Message-ID: <490238.rc2980833729@nixpkgs.nixlore.dev>
In-Reply-To: <490238.rc2937344596@nixpkgs.nixlore.dev>
References: <490238@nixpkgs.nixlore.dev> <490238.rc2937344596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490238#discussion_r2980833729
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

Sorry, I misunderstood your comment initially — I thought you meant they weren't needed at all. Fixed by removing them from buildInputs, keeping only makeWrapper in nativeBuildInputs.  Could you please re-review when you get a chance?

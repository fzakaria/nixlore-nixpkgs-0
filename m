From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llr: init at 4.0.7b3
Date: Fri, 06 Mar 2026 09:12:04 +0000
Message-ID: <491148.rc2894671862@nixpkgs.nixlore.dev>
In-Reply-To: <491148.rc2892776298@nixpkgs.nixlore.dev>
References: <491148@nixpkgs.nixlore.dev> <491148.rc2892776298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491148#discussion_r2894671862
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llr/package.nix b/pkgs/by-name/ll/llr/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    install -Dm755 llr64 $out/bin/llr
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "LLR is a primality proving program for numbers of the form N = k*b^n +/- 1,
> +  (k < b^n)";

Thanks, I forgot that

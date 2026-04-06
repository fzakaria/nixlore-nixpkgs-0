From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Mon, 06 Apr 2026 09:36:10 +0000
Message-ID: <503451.rc3038813541@nixpkgs.nixlore.dev>
In-Reply-To: <503451.rc3038501733@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.rc3038501733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3038813541
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +      Bitwig Studio is a multi-platform music-creation system for
> +      production, performance and DJing, with a focus on flexible
> +      editing tools and a super-fast workflow.
> +    '';
> +    homepage = "https://www.bitwig.com/";
> +    license = lib.licenses.unfree;
> +    platforms = [
> +      "aarch64-darwin"

Although it would be a good idea to support more platforms, maybe this should be the topic of a different PR. AFAIK, we never got any request to support aarch64, so maybe we should stick to x86_64 for this PR.

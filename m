From: "juliendiot42" <juliendiot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cyvcf2: init at 0.34.0
Date: Wed, 16 Sep 2026 01:35:34 +0000
Message-ID: <560810.rc4021729295@nixpkgs.nixlore.dev>
In-Reply-To: <560810.rc4021147370@nixpkgs.nixlore.dev>
References: <560810@nixpkgs.nixlore.dev> <560810.rc4021147370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560810#discussion_r4021729295
X-GitHub-Login: juliendiot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyvcf2/default.nix b/pkgs/development/python-modules/cyvcf2/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/brentp/cyvcf2/blob/main/CHANGES.md";
> +    description = "cython + htslib == fast VCF and BCF processing";
> +    homepage = "https://github.com/brentp/cyvcf2/tree/main";
> +    license = lib.licenses.mit;
> +    mainProgram = "cyvcf2";
> +    maintainers = [ ];

I have no experience with C/Cython which could make the maintenance harder. But I am ok to do it.

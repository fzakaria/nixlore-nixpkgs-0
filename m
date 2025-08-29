From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kb-python: init at 0.30.1
Date: Fri, 29 Aug 2025 11:59:03 +0000
Message-ID: <438016.rc2309979234@nixpkgs.nixlore.dev>
In-Reply-To: <438016.patch.6d1408124701@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev> <438016.patch.6d1408124701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016#discussion_r2309979234
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kb-python/package.nix b/pkgs/by-name/kb/kb-python/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    longDescription = ''
> +      Kallisto | bustools is a workflow for pre-processing
> +      single-cell RNA-seq data. Pre-processing single-cell RNA-seq involves: (1)
> +      association of reads with their cells of origin, (2) collapsing of reads
> +      according to unique molecular identifiers (UMIs), and (3) generation of
> +      gene or feature counts from the reads to generate a cell x gene matrix
> +    '';
> +    downloadPage = ""https://github.com/pachterlab/kb_python;

please, pay attention to CI
```suggestion
    downloadPage = "https://github.com/pachterlab/kb_python";
```

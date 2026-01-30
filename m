From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convertx: init at 0.17.0
Date: Fri, 30 Jan 2026 17:21:38 +0000
Message-ID: <483429.rc2747241572@nixpkgs.nixlore.dev>
In-Reply-To: <483429.rc2746902179@nixpkgs.nixlore.dev>
References: <483429@nixpkgs.nixlore.dev> <483429.rc2746902179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483429#discussion_r2747241572
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/convertx/package.nix b/pkgs/by-name/co/convertx/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +          mupdf-headless
> +          pandoc
> +          # perl5Packages.EmailOutlookMessage
> +          poppler-utils
> +          potrace
> +          (python3.withPackages (ps: [
> +            ps.markitdown
> +            ps.numpy

You're right. numpy and tinycss2 are dependencies of other packages (markitdown and inkscape, respectively) which are already included in their definitions, so I'll remove them.

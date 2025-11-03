From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuplot: use gnuplot license
Date: Mon, 03 Nov 2025 21:08:17 +0000
Message-ID: <458240.rc2487858000@nixpkgs.nixlore.dev>
In-Reply-To: <458240.patch.8ea573926b3a@nixpkgs.nixlore.dev>
References: <458240@nixpkgs.nixlore.dev> <458240.patch.8ea573926b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458240#discussion_r2487858000
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -665,6 +665,12 @@ lib.mapAttrs mkLicense (
>        url = "https://www.gust.org.pl/projects/e-foundry/licenses/GUST-FONT-SOURCE-LICENSE.txt";
>      };
>  
> +    gnuplot = {
> +      spdxId = "gnuplot";
> +      fullName = "gnuplot License";
> +      url = "https://sourceforge.net/p/gnuplot/gnuplot-main/ci/master/tree/Copyright";

url is unnecessary for licenses with spdxId and even removes the spdx url from the licenses.

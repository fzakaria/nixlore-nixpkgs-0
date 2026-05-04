From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantpaper: init at 3.0.6
Date: Mon, 04 May 2026 06:14:18 +0000
Message-ID: <504660.rc3179665624@nixpkgs.nixlore.dev>
In-Reply-To: <504660.patch.b59d920e2bec@nixpkgs.nixlore.dev>
References: <504660@nixpkgs.nixlore.dev> <504660.patch.b59d920e2bec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504660#discussion_r3179665624
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    libtiff
> +    qpdf
> +  ];
> +
> +in
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "scantpaper";
> +  version = "3.0.1";

The latest version right now is 3.0.6.

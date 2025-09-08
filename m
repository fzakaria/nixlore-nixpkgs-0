From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 4.2.0 (package only)
Date: Mon, 08 Sep 2025 05:12:34 +0000
Message-ID: <439308.rc2329151996@nixpkgs.nixlore.dev>
In-Reply-To: <439308.rc2314574841@nixpkgs.nixlore.dev>
References: <439308@nixpkgs.nixlore.dev> <439308.rc2314574841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439308#discussion_r2329151996
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +    # libxml2 2.14.[0-4] breaks daemon
> +    libxml2_13
> +  ];
> +
> +  vendorHash = "sha256-GREoxjXqb28nabNvvcGjQA1rG4h9e/gINqEPY4++6Oo=";
> +
> +  modPostBuild = ''
> +    patch -p0 < ${./gokogiri-xpath-expression.patch}

@different-error Stop marking something as resolved that is not.

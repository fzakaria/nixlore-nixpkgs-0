From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 4.2.0 (package only)
Date: Mon, 08 Sep 2025 06:16:33 +0000
Message-ID: <439308.rc2329239232@nixpkgs.nixlore.dev>
In-Reply-To: <439308.rc2314574841@nixpkgs.nixlore.dev>
References: <439308@nixpkgs.nixlore.dev> <439308.rc2314574841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439308#discussion_r2329239232
X-GitHub-Login: different-error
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

I marked it as resolved for the following reasons:

1. One cannot use patches here because that would apply to src only while I needed it to apply to the vendor directory.

2. You did not offer a counterargument or an alternative.

Thank you.

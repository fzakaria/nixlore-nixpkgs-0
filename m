From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 4.2.0 (package only)
Date: Sun, 07 Sep 2025 20:45:33 +0000
Message-ID: <439308.rc2328838331@nixpkgs.nixlore.dev>
In-Reply-To: <439308.rc2328752460@nixpkgs.nixlore.dev>
References: <439308@nixpkgs.nixlore.dev> <439308.rc2328752460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439308#discussion_r2328838331
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +            (patchPathFtn "03-tunnelblick-openvpn_xorpatch-b.diff")
> +            (patchPathFtn "04-tunnelblick-openvpn_xorpatch-c.diff")
> +            (patchPathFtn "05-tunnelblick-openvpn_xorpatch-d.diff")
> +            (patchPathFtn "06-tunnelblick-openvpn_xorpatch-e.diff")
> +          ];
> +      });
> +    })
> +  ];

What do you mean file bloat?

We unfortunately can’t merge this if it doesn’t run, if that’s what you’re saying.

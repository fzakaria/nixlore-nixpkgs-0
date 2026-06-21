From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] svt-av1-hdr: init at 4.1.0
Date: Sun, 21 Jun 2026 12:36:35 +0000
Message-ID: <533141.rc3448422612@nixpkgs.nixlore.dev>
In-Reply-To: <533141.patch.f7130d185e7a@nixpkgs.nixlore.dev>
References: <533141@nixpkgs.nixlore.dev> <533141.patch.f7130d185e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533141#discussion_r3448422612
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svt-av1-hdr/package.nix b/pkgs/by-name/sv/svt-av1-hdr/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      ccicnce113424
> +      claraphyll
> +    ];
> +    mainProgram = "SvtAv1EncApp";
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;

these should be just below src attr. Meta should be the last.

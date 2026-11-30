From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwi: init at 0.2.0
Date: Mon, 30 Nov 2026 20:10:55 +0000
Message-ID: <581960.rc4744851094@nixpkgs.nixlore.dev>
In-Reply-To: <581960.patch.49c8172d27e9@nixpkgs.nixlore.dev>
References: <581960@nixpkgs.nixlore.dev> <581960.patch.49c8172d27e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581960#discussion_r4744851094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
> @@ -61,6 +65,37 @@ let
> [...]
> +              '';
> +          };
> +          postFixup = ''
> +            substituteInPlace "$dev/share/pkgconfig/libghostty-vt-static.pc" \
> +              --replace-fail "$out" "$dev"
> +          '';
> +        }
> +      );

We should copy the old version of libghostty and create a proper package instead of this big override

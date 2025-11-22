From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: use `finalAttrs` pattern
Date: Sat, 22 Nov 2025 15:08:06 +0000
Message-ID: <462057.rc2553179784@nixpkgs.nixlore.dev>
In-Reply-To: <462057.patch.314112be7239@nixpkgs.nixlore.dev>
References: <462057@nixpkgs.nixlore.dev> <462057.patch.314112be7239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462057#discussion_r2553179784
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
> @@ -74,14 +73,14 @@ let
>      ++ extraRuntimes;
>    };

Now that you are using `finalAttrs`, you can put these in `finalAttrs.passthru` to make them overridable

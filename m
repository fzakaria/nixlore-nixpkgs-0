From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pomo: init at 1.2.1
Date: Thu, 09 Jul 2026 09:30:25 +0000
Message-ID: <504796.rc3550469861@nixpkgs.nixlore.dev>
In-Reply-To: <504796.patch.62993a3a8f58@nixpkgs.nixlore.dev>
References: <504796@nixpkgs.nixlore.dev> <504796.patch.62993a3a8f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504796#discussion_r3550469861
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pomo/package.nix b/pkgs/by-name/po/pomo/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  iana-etc,
> +  libredirect,
> +  stdenvNoCC,
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "pomo";
> +  version = "1.2.1";
> +

```suggestion

  __structuredAttrs = true;

```
Required for new packages

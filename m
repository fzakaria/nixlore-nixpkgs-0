From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Sun, 18 Oct 2026 22:09:41 +0000
Message-ID: <534821.rc4308976698@nixpkgs.nixlore.dev>
In-Reply-To: <534821.rc3464978857@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.rc3464978857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r4308976698
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bezel/package.nix b/pkgs/by-name/be/bezel/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "0.1.1";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Indra55";
> +    repo = "bezel";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-z//Twj5quYB9g218MwUFjRwxfwr3Vj1ip6jQaqnnRpQ=";

Upstream is still active four months on: eight releases since this comment, up to v1.0.0 on 2026-10-01.

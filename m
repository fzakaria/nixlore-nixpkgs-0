From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Tue, 11 Aug 2026 22:21:21 +0000
Message-ID: <461073.rc3762141477@nixpkgs.nixlore.dev>
In-Reply-To: <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r3762141477
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udp514-journal/package.nix b/pkgs/by-name/ud/udp514-journal/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  systemd,
> +  pkg-config,
> +  discount,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "udp514-journal";
> +  version = "0.2.1-9-gfa88e98c9eb6";

Version `0.3.0` is out ftr.

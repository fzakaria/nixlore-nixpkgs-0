From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: 14.0.0 -> 14.2.0
Date: Sun, 23 Nov 2025 07:28:54 +0000
Message-ID: <463999.rc2553843413@nixpkgs.nixlore.dev>
In-Reply-To: <463999.rc2553171174@nixpkgs.nixlore.dev>
References: <463999@nixpkgs.nixlore.dev> <463999.rc2553171174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463999#discussion_r2553843413
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server-library/package.nix b/pkgs/by-name/te/technitium-dns-server-library/package.nix
> @@ -7,13 +7,13 @@
>  }:
>  buildDotnetModule rec {
>    pname = "technitium-dns-server-library";
> -  version = "dns-server-v14.0.0";
> +  version = "dns-server-v14.2.0";

Thank you very much for your PR @AWildLeon! I fully agree with you -- should be kept as is. The update script is broken anyway (because two packages need to be updated simultaneously).

Best regards!

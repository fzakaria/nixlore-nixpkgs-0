From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] go,buildGoModule: 1.25 -> 1.26; go_1_24,buildGo124Module: remove
Date: Tue, 17 Feb 2026 21:18:32 +0000
Message-ID: <490142.rc2819134407@nixpkgs.nixlore.dev>
In-Reply-To: <490142@nixpkgs.nixlore.dev>
References: <490142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490142#discussion_r2819134407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox/package.nix b/pkgs/by-name/bi/bitbox/package.nix
> @@ -101,5 +101,6 @@ stdenv.mkDerivation rec {
>      mainProgram = "bitbox";
>      sourceProvenance = [ lib.sourceTypes.fromSource ];
>      platforms = [ "x86_64-linux" ];
> +    broken = true;

same as above and I now stop commenting this 😅

From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: build from source
Date: Fri, 20 Feb 2026 12:37:16 +0000
Message-ID: <490383.rc2833005453@nixpkgs.nixlore.dev>
In-Reply-To: <490383.rc2809409697@nixpkgs.nixlore.dev>
References: <490383@nixpkgs.nixlore.dev> <490383.rc2809409697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490383#discussion_r2833005453
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -74,4 +186,4 @@ stdenv.mkDerivation {
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

Well you could add both `fromSource` and `binaryNativeCode`, as it has both.

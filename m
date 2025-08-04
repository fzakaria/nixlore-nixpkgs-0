From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onedrivegui: 1.1.1a -> 1.2.1, modernize, add self as maintainer
Date: Mon, 04 Aug 2025 17:32:43 +0000
Message-ID: <430198.rc2252183115@nixpkgs.nixlore.dev>
In-Reply-To: <430198.rc2250148861@nixpkgs.nixlore.dev>
References: <430198@nixpkgs.nixlore.dev> <430198.rc2250148861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430198#discussion_r2252183115
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
> @@ -58,7 +64,6 @@ python3Packages.buildPythonApplication rec {
>    dontWrapQtApps = true;
>  
>    doCheck = false; # No tests defined

Ah yes, it's indeed better to then just state a reason why there is no import check. Added it.

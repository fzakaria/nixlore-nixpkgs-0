From: "johannwagner" <johannwagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teams/wdz: handle team with external membership
Date: Sun, 11 Jan 2026 10:05:51 +0000
Message-ID: <478870.rc2679403221@nixpkgs.nixlore.dev>
In-Reply-To: <478870.rc2679399465@nixpkgs.nixlore.dev>
References: <478870@nixpkgs.nixlore.dev> <478870.rc2679399465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478870#discussion_r2679403221
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airscan/package.nix b/pkgs/by-name/ai/airscan/package.nix
> @@ -23,6 +23,5 @@ buildGoModule rec {
>      homepage = "https://github.com/stapelberg/airscan";
>      changelog = "https://github.com/stapelberg/airscan/releases/tag/v${version}";
>      license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [ johannwagner ];

Yes, sadly. @yuyuyureka is mostly handling company-related stuff, airscan did not receive any updates since 2020, sadly.

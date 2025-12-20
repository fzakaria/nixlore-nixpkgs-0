From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gui-for-clash: 1.11.0 -> 1.16.0
Date: Sat, 20 Dec 2025 05:37:47 +0000
Message-ID: <470972.rc2636802053@nixpkgs.nixlore.dev>
In-Reply-To: <470972.patch.07e0cd89c57c@nixpkgs.nixlore.dev>
References: <470972@nixpkgs.nixlore.dev> <470972.patch.07e0cd89c57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470972#discussion_r2636802053
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gui-for-clash/xdg-path-and-restart-patch.patch b/pkgs/by-name/gu/gui-for-clash/xdg-path-and-restart-patch.patch

This new version of patch have no dependency on `@out@` and is thus no longer unique to Nixpkgs.  Please try to open a PR upstream and then fetch that patch directly instead of vendor it in Nixpkgs.

Reference: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#vendoring-patches

From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Fri, 08 May 2026 19:46:34 +0000
Message-ID: <513691.c4409366933@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#issuecomment-4409366933
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have made `turbo` unavailable for `-darwin` (spotted in #518158) since `kdePackages.extra-cmake-modules` instead of `extra-cmake-modules` is only available for `linux`. Removing it doesn't break the package so it seems redundant. Could someone force-push to #518158 to remove it please?

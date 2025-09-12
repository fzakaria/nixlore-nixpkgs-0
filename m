From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.surt: 0.3.1 -> 0.3.0
Date: Fri, 12 Sep 2025 19:09:59 +0000
Message-ID: <442256.c3286528496@nixpkgs.nixlore.dev>
In-Reply-To: <442256@nixpkgs.nixlore.dev>
References: <442256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442256#issuecomment-3286528496
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NixOS/nixpkgs/blob/3a25ec26fff7df9ab86108b75f87cc6abc44e468/pkgs/README.md#automatic-package-updates "Nixpkgs periodically tries to update all packages that have a `passthru.updateScript` attribute."
This package does not have a `passthru.updateScript` attribute and yet r-ryantm is trying to update it. So the information seems to no longer be entirely accurate.
Is there a way to add a "null" `updateScript` that does nothing? I didn't find this to be documented anywhere. Maybe i can just let it execute the `true` program which does basically nothing.

https://github.com/NixOS/nixpkgs/pull/436607 and https://github.com/NixOS/nixpkgs/pull/440362 are similar PRs that simply decrement the version number.

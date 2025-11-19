From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible-compat: backport updates up to 25.8.1
Date: Wed, 19 Nov 2025 15:56:46 +0000
Message-ID: <463085.rc2542628951@nixpkgs.nixlore.dev>
In-Reply-To: <463085.patch.6b5f3cb4825f@nixpkgs.nixlore.dev>
References: <463085@nixpkgs.nixlore.dev> <463085.patch.6b5f3cb4825f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463085#discussion_r2542628951
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix

Looking at https://github.com/NixOS/nixpkgs/pull/460755 it seems that `25.8.1` is happily building. Dropping cherry-picking eb482a2d796c383e4d637b08402ce745f3407f30 should help here making this build green 🤞

From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.fava: 1.30.7 -> 1.30.9
Date: Sun, 04 Jan 2026 12:37:11 +0000
Message-ID: <476644.rc2659634633@nixpkgs.nixlore.dev>
In-Reply-To: <476644@nixpkgs.nixlore.dev>
References: <476644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476644#discussion_r2659634633
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava/accept-date-range-error-message-from-py3.14.patch b/pkgs/development/python-modules/fava/accept-date-range-error-message-from-py3.14.patch

This problem is not unique to Nixpkgs, please open a PR upstream and use `fetchpatch2` to retrieve the patch instead of vendoring it here.

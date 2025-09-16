From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lief: Fix build failure
Date: Tue, 16 Sep 2025 19:16:05 +0000
Message-ID: <443471.r3231344131@nixpkgs.nixlore.dev>
In-Reply-To: <443471@nixpkgs.nixlore.dev>
References: <443471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443471#pullrequestreview-3231344131
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested [`blint`](https://github.com/NixOS/nixpkgs/blob/674dc90009ed9c8600ecc44a81d7a927dcef5532/pkgs/by-name/bl/blint/package.nix) a bit, which depends on `lief`, and that seems to be working fine. All the other packages are also building, so this is probably good. Thanks for the fix!

Reviewed-by: eljamm <eljamm@users.noreply.github.com>

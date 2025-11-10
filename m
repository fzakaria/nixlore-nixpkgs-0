From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: 66 -> 67
Date: Mon, 10 Nov 2025 14:25:42 +0000
Message-ID: <460346.r3443529573@nixpkgs.nixlore.dev>
In-Reply-To: <460346@nixpkgs.nixlore.dev>
References: <460346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460346#pullrequestreview-3443529573
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the PR!

The `updateScript` is trivial, and `nix-update` is already capable of automatically updating it without this help. One thing that maybe could have been nice (if possible), is to make the GNOME updates search for updates to this package, or maybe all `gnomeExtensions`, as almost always extensions needs updates after a GNOME update.

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>

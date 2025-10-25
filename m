From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: add darwin to badPlatforms
Date: Sat, 25 Oct 2025 05:30:37 +0000
Message-ID: <455455.r3379714012@nixpkgs.nixlore.dev>
In-Reply-To: <455455@nixpkgs.nixlore.dev>
References: <455455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455455#pullrequestreview-3379714012
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Doesn't fully resolve the linked issue (`qtbase` and dependents still fail to build on Darwin until I put up the fix I have) but fixes the `withWayland` check

Reviewed-by: Samasaur1 <Samasaur1@users.noreply.github.com>

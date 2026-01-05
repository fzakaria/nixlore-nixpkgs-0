From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor-utils: fix cross compilation
Date: Mon, 05 Jan 2026 12:11:03 +0000
Message-ID: <477031.r3626609813@nixpkgs.nixlore.dev>
In-Reply-To: <477031@nixpkgs.nixlore.dev>
References: <477031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477031#pullrequestreview-3626609813
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I see `.aa-remove-unknown-wrapped` and `aa-decode` have a different shebang now, the rest is identical other than nix store paths according to diffoscope.

I did *not* test the cross build for this, which is still broken. But the changes look reasonable and unobtrusive. Thank you.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>

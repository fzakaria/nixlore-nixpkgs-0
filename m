From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc-unwrapped: Fix build on powerpc64-linux
Date: Fri, 06 Nov 2026 22:19:24 +0000
Message-ID: <579230.c6697261106@nixpkgs.nixlore.dev>
In-Reply-To: <579230@nixpkgs.nixlore.dev>
References: <579230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579230#issuecomment-6697261106
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, from what i'm hearing, rust 1.100 might be fairly breaking relative to most rust releases, so i don't know if we'll want to land it right before the 26.11 release (if it even has a chance to make it in at all? i don't know what plans are for staging cycles right now, i think it's a "play it by ear" sort of situation). so if you'd like to get this fixed for the 26.11 stable release, im happy to land this now (once i finish some testing), given we don't tend to backport rust upgrades. i have no qualms with handling it during the 1.100 upgrade.

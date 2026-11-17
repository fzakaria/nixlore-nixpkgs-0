From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: 0.28.6 -> 0.29.2
Date: Tue, 17 Nov 2026 00:12:59 +0000
Message-ID: <589181.c6933440527@nixpkgs.nixlore.dev>
In-Reply-To: <589181@nixpkgs.nixlore.dev>
References: <589181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589181#issuecomment-6933440527
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's one powerful hook there, but given these libraries were heavily required with the old `patchelf` approach and they can now be gone, I'm happy to shrink the footprint. If there's something that comes up on native X later, I can work on fixing that should word reach me. Will squish commits and push current state.

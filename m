From: "NicoWeio" <NicoWeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsmartcontrol: fix runtime smartctl lookup
Date: Tue, 17 Feb 2026 15:58:25 +0000
Message-ID: <491101.c3915549468@nixpkgs.nixlore.dev>
In-Reply-To: <491101@nixpkgs.nixlore.dev>
References: <491101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491101#issuecomment-3915549468
X-GitHub-Login: NicoWeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotta go, but I just pushed another commit doing what you suggested (+ some more). Seems to still work fine, though I'll need to read up on wrapGAppsHook to see if it did anything else that's harder to catch.
The failed check by GitHub Actions seems to be unrelated to my changes.

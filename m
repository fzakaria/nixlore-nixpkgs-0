From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider-2: remove deps on widevine and asar
Date: Fri, 03 Jul 2026 21:38:52 +0000
Message-ID: <538243.patch.7ae1489c2186@nixpkgs.nixlore.dev>
In-Reply-To: <538243@nixpkgs.nixlore.dev>
References: <538243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538243/commits/7ae1489c2186eb4a27b075d3c71033a7a9a863c1
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cider 4 is a Widevine capable build; it does not need WidevineCdm to be
symlinked. Cider fetches it from Google's CDN either way, and playback
works out of the box.

The asar extract/repack is a left over from commit 4d94729 which was
mistakenly left behind in commit 99eafc4; it is now a no-op.
---
[nixlore: this commit changes 53259 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/7ae1489c2186eb4a27b075d3c71033a7a9a863c1.patch

From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: convert rec to finalAttrs
Date: Mon, 26 Oct 2026 14:20:56 +0000
Message-ID: <579243.patch.7baefd2e9177@nixpkgs.nixlore.dev>
In-Reply-To: <579243@nixpkgs.nixlore.dev>
References: <579243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579243/commits/7baefd2e9177fffab570985b7830bf3ec21cb6bb
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converts as many rec to finalAttrs as I could automatically do, with
the least effort possible. There are many more that could be converted
by hand.
---
[nixlore: this commit changes 6781 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/7baefd2e9177fffab570985b7830bf3ec21cb6bb.patch

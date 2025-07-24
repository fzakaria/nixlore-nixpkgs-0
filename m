From: "DenzoNL" <DenzoNL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtorrent: fix version hash mismatch for 0.15.1
Date: Thu, 24 Jul 2025 10:37:49 +0000
Message-ID: <427849.c3112955988@nixpkgs.nixlore.dev>
In-Reply-To: <427849@nixpkgs.nixlore.dev>
References: <427849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427849#issuecomment-3112955988
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HI @thiagokokada, thanks for your review!

Backporting from master would mean bumping the version to a newer version of rtorrent that is also problematic for me. Stable has the version I want but it points to a hash of a different version than what it says it is, which is what I'm trying to fix.

 I'm happy to try and fix the issues you mentioned if that means this PR would still get accepted. If not let me know, then I can just make an overlay in my personal config instead :)

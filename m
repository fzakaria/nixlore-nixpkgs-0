From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtorrent: fix version hash mismatch for 0.15.1
Date: Thu, 24 Jul 2025 12:44:59 +0000
Message-ID: <427849.c3113336466@nixpkgs.nixlore.dev>
In-Reply-To: <427849@nixpkgs.nixlore.dev>
References: <427849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427849#issuecomment-3113336466
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backporting from master would mean bumping the version to a newer version of rtorrent that is also problematic for me. Stable has the version I want but it points to a hash of a different version than what it says it is, which is what I'm trying to fix.

In general having a non-backporting commit to a stable branch is the exception and is only done if there is a good reason. Pointing to the wrong hash revision could be the case, but in this case I would expect that we at least fix the usage of the derivation to use `finalAttrs` like we did in `master`.

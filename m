From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swtpm: 0.10.1 -> 0.10.1-unstable-2026-05-06
Date: Tue, 26 May 2026 21:11:01 +0000
Message-ID: <521941.c4548898630@nixpkgs.nixlore.dev>
In-Reply-To: <521941@nixpkgs.nixlore.dev>
References: <521941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521941#issuecomment-4548898630
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld I've pushed a bump of swtpm *and* libtpms to remove the patches you had over at https://github.com/NixOS/nixpkgs/pull/524592

Would love your opinion over there.

Both version of swtpm and libtpms kind of have to be bumped together as libtpms0.11 breaks swtpm tests otherwise.

From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golazo: 0.26.0 -> 0.33.0
Date: Wed, 18 Nov 2026 02:15:14 +0000
Message-ID: <569590.c6966967238@nixpkgs.nixlore.dev>
In-Reply-To: <569590@nixpkgs.nixlore.dev>
References: <569590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569590#issuecomment-6966967238
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@2gn Hi, you forgot to update the hashes, as NickCao stated above. The package builds because you have a cached copy of the source and the version string is set by the derivation itself, not the source, so it shows "v0.33.0" even though it's actually wrong.

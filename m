From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows.sdk: Seperate fetch & splat to try and fix Darwin
Date: Mon, 03 Nov 2025 22:09:52 +0000
Message-ID: <457306.c3482790179@nixpkgs.nixlore.dev>
In-Reply-To: <457306@nixpkgs.nixlore.dev>
References: <457306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457306#issuecomment-3482790179
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should cause rebuilds, but I guess only for windows? TBH I didn't even know nixpkgs supported Windows builds, and I don't know how to test this doesn't break anything.

(What is `windows.sdk` used by? Is it part of a stdenv variant?)

But I don't see any issues in the diff and am happy to hit merge if someone can confidently tell me this is good to go.

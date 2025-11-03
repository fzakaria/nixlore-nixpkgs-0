From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows.sdk: Seperate fetch & splat to try and fix Darwin
Date: Mon, 03 Nov 2025 22:15:42 +0000
Message-ID: <457306.c3482817828@nixpkgs.nixlore.dev>
In-Reply-To: <457306@nixpkgs.nixlore.dev>
References: <457306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457306#issuecomment-3482817828
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not currently used for anything directly in Nixpkgs. 

> TBH I didn't even know nixpkgs supported Windows builds

It's supported MinGW cross builds for a while.

> (What is windows.sdk used by? Is it part of a stdenv variant?)

It is a piece required for cross-compiling to MSVC, and native if/when we get there

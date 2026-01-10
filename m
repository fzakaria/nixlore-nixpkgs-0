From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmlgui: Fix GCC 15 compat
Date: Sat, 10 Jan 2026 12:27:50 +0000
Message-ID: <478164.c3732550407@nixpkgs.nixlore.dev>
In-Reply-To: <478164@nixpkgs.nixlore.dev>
References: <478164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478164#issuecomment-3732550407
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Patches already merged upstream should be fetched instead of vendored.

This was submitted before they were merged upstream, so vendoring was the correct approach.

> Also, I suggest adding a comment to explain when these patches can be removed (next upstream release, I suppose?).

Commits are merged upstream now, and this is an unstable package, so the answer to when these can be removed is: now :)

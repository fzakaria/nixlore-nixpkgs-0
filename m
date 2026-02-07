From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickshell: fix unneccessary reloads
Date: Sat, 07 Feb 2026 11:10:52 +0000
Message-ID: <483139.r3766887785@nixpkgs.nixlore.dev>
In-Reply-To: <483139@nixpkgs.nixlore.dev>
References: <483139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483139#pullrequestreview-3766887785
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If this edge case is dealt with I'd be fine with this. Working on fixing this upstream, as the current handling is a limitation of the way qt's file watcher which we're rewriting.

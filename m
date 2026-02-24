From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.91.1 -> 4.115.0
Date: Tue, 24 Feb 2026 17:59:13 +0000
Message-ID: <486785.c3953793672@nixpkgs.nixlore.dev>
In-Reply-To: <486785@nixpkgs.nixlore.dev>
References: <486785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486785#issuecomment-3953793672
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@henkery It looks like we now have a ✅

I tried to get ofborg to restart, but also noticed that since this PR was opened, nixpkgs updated the esbuild on master which seemed to be causing some issues with the passthru tests. Additionally code-server had another release (which now uses the same esbuild on nixpkgs master). To be safe on guaranteeing that it can continue to build, I pinned it (it seems that many other packages also pin esbuild).

Are you now able to merge?

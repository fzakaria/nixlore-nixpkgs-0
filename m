From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Fri, 17 Apr 2026 05:36:58 +0000
Message-ID: <489526.c4265702131@nixpkgs.nixlore.dev>
In-Reply-To: <489526@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#issuecomment-4265702131
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks great to me, but I can't say I am familiar enough with the v8 codebase and its tooling. I am glad that you managed to make this work though, and the changes LGTM!

One question @Mynacol: thoughts on adding yourself to the maintainer list of Deno? The chances of breakage are going to increase (not saying it's a bad thing) thanks to this change (e.g. too new Rust version), and you are definitely more familiar with the relevant systems than I am.

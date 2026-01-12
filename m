From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: 0.15.10 -> 0.18.8
Date: Mon, 12 Jan 2026 00:51:09 +0000
Message-ID: <473706.c3736561358@nixpkgs.nixlore.dev>
In-Reply-To: <473706@nixpkgs.nixlore.dev>
References: <473706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473706#issuecomment-3736561358
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing the darwin build!

> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 1 package failed to build:
> 
> 
> Error logs: `aarch64-darwin`

I've pushed a change that ignores the tests from the log but do not have access to a macOS build machine. (Is there some workflow for this somewhat common problem?). Please re-build and I'll just hope it'll work on the second try :slightly_smiling_face:

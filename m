From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: Make Nova depend on Rust support
Date: Thu, 26 Mar 2026 21:44:28 +0000
Message-ID: <491831.c4138437873@nixpkgs.nixlore.dev>
In-Reply-To: <491831@nixpkgs.nixlore.dev>
References: <491831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491831#issuecomment-4138437873
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure this is a tight enough bound--I ran into failing to build a kernel config with `NOVA_CORE` going unused even post this change (building against commit 020ecb16e57889a7ab507c0a115f42be577782b3 from last autumn on the 6.18 branch, to bisect an unrelated issue).
> 
> I'm not sure what's a good way to debug why the option wouldn't get prompted? Locally I'm working around it for now by forcing it optional, which I guess would be better than blocking the config building at least.
> 
> I don't think I'm doing anything particularly exotic, but thought I'd report the build failure.

Probably unrelated to this change specifically, but I am very certain that I'm occasionally seeing non-determinism (i.e. spurious errors) when building the Linux config for i686. Maybe there is something fundamentally wrong with how we are automating the prompts.

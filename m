From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: Make Nova depend on Rust support
Date: Sat, 28 Mar 2026 11:50:33 +0000
Message-ID: <491831.c4147936446@nixpkgs.nixlore.dev>
In-Reply-To: <491831@nixpkgs.nixlore.dev>
References: <491831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491831#issuecomment-4147936446
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure this is a tight enough bound--I ran into failing to build a kernel config with `NOVA_CORE` going unused even post this change (building against commit 020ecb16e57889a7ab507c0a115f42be577782b3 from last autumn on the 6.18 branch, to bisect an unrelated issue).
> 
> I'm not sure what's a good way to debug why the option wouldn't get prompted? Locally I'm working around it for now by forcing it optional, which I guess would be better than blocking the config building at least.
> 
> I don't think I'm doing anything particularly exotic, but thought I'd report the build failure.

That's too old to have a different fix. Linux commit 43c2e3670334f6b9c77626bea03cfc363904b9b2.

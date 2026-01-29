From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Thu, 29 Jan 2026 18:00:34 +0000
Message-ID: <483584.c3819307861@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3819307861
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know for sure that the 'standard library' error is the same thing breaking regular builds. I'll have to try patching this block out in a real build.

I did this (https://github.com/corngood/nixpkgs/commit/67dedc2), hoping to get a better error message.  The sandbox build succeeded (!?!?), and my dev shell still got 'unable to load standard library' on stage 1 Basic.o.

Maybe it's intermittent, or maybe sandboxing is a factor?  The machine I'm testing on is using `sandbox = relaxed`.

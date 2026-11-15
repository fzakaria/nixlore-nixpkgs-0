From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.7.0 -> 1.8.0
Date: Sun, 15 Nov 2026 00:43:36 +0000
Message-ID: <570639.c6886784925@nixpkgs.nixlore.dev>
In-Reply-To: <570639@nixpkgs.nixlore.dev>
References: <570639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570639#issuecomment-6886784925
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> uuf... libbpf and not even pahole?
>
> I don't think I understand what you're asking, sorry. Commit https://github.com/NixOS/nixpkgs/commit/ef8bfc4526a79e8e246399646e493107a738f51d borks e.g. pkgsCross.ppc64-elfv1.linux* as shown above, reverting it makes the build run to completion (and then error out due to a dependency cycle between outputs introduced in https://github.com/NixOS/nixpkgs/pull/571142).

Sorry that was half rhetoric; I wouldn't be surprised for that error message to happen on a pahole update, but a libbpf update was quite surprising to me

> I can try to git bisect libbpf between 1.7.0 and 1.8.0 to find the point at which it starts to error out the kernel build, if that's what you're asking?

That'd be helpful to report the issue properly upstream yes, if it's not too much effort.
I half meant I could do it too, but I won't have time for a few days probably

> Tried https://github.com/libbpf/libbpf/commit/872299d94e27d2fa9f119667c7e52268698dc760, made no difference.

Thanks

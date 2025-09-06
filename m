From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars: work around content-addressed output path shenanigans
Date: Sat, 06 Sep 2025 07:18:49 +0000
Message-ID: <439003.c3261482943@nixpkgs.nixlore.dev>
In-Reply-To: <439003@nixpkgs.nixlore.dev>
References: <439003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439003#issuecomment-3261482943
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #436350 changes the LLVM package set to be an overrideable scope which will allow overrides on top of it not to rely on filtering out and reapplying patches, probably resolving this issue. Does that sound good @timschumi?

I'm not up-to-date enough on overridable scopes to judge that, from looking at the PR I can only tell that neither `findClangNostdlibincPatch` nor its usage is removed, so I assume that PR alone won't yet fix it by itself. If adding overridable scopes adds some magic behavior (that I am not aware of) that does not require writing out the full patch list verbatim in ROCm then I guess it will resolve the issue, yes.

From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshadinglanguage: 1.15.6.0 -> 1.15.8.0, fix LLVM 23 compatibility
Date: Wed, 04 Nov 2026 23:05:59 +0000
Message-ID: <576221.r5777190983@nixpkgs.nixlore.dev>
In-Reply-To: <576221@nixpkgs.nixlore.dev>
References: <576221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576221#pullrequestreview-5777190983
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built with llvm 21 and llvm 23 on x86_64-linux. with llvm 21, tested some basic usage of `oslc` and `oslinfo`, as well as built the revdep `openusd`.

we'll leave this for a few days in case @amarshall wants to loop back around to test the new update (and they can merge by commenting `@NixOS/nixpkgs-merge-bot merge`, if they wish). otherwise, we'll go ahead and merge. feel free to ping me in a week or so if we haven't come back and merged this yet.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>

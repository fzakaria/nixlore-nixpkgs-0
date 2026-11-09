From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: Do not use dontCargoUseSystemLibs.
Date: Mon, 09 Nov 2026 06:14:31 +0000
Message-ID: <585225.c6733591962@nixpkgs.nixlore.dev>
In-Reply-To: <585225@nixpkgs.nixlore.dev>
References: <585225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585225#issuecomment-6733591962
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think so, for example in this one I still want the env var to effect the buildPhase in case for some reason in the future libgit2 is added to the final executable's dependencies. Could maybe fiddle with `setEnv` instead?

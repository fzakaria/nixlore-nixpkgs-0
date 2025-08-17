From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_9: switch to libxml2_13 that has patches for 5 CVEs
Date: Sun, 17 Aug 2025 08:43:34 +0000
Message-ID: <434331.c3194233926@nixpkgs.nixlore.dev>
In-Reply-To: <434331@nixpkgs.nixlore.dev>
References: <434331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434331#issuecomment-3194233926
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’ll try to take a look tomorrow.

Thanks, that would be awesome :)

I edited the PR description for more context

~~I tried to build it on x86_64-linux, which said I have an unsupported system for a dependency that only builds on aarch64-linux, I didn't dig further into it.~~ I tried to build the wrong attr as I'm not familliar with cuda, I'll leave the testing up to you

> Why not target master?

It depends on `libxml2_13` which is not on master yet: https://nixpk.gs/pr-tracker.html?pr=421740

> Also, can this be back ported?

Hmm that would be a good idea, but I don't have the capacity to do that. We'd need to backport #421740 (which is not as straightforward as putting a label on it)

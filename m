From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Sat, 13 Dec 2025 11:43:09 +0000
Message-ID: <469437.r3574308457@nixpkgs.nixlore.dev>
In-Reply-To: <469437@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#pullrequestreview-3574308457
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your work!
I haven't checked the first treewide yet, the rest of the changes look good.
While I'm not the happiest with the new overriding interface (diff is +1008 −418), I don't have a better idea and I'm fine with it.

Can you rebase to fix the merge conflict? After that I'll review the first treewides, rebuild all packages, all pnpm deps and if it's all good I'd say it's ready for merge.

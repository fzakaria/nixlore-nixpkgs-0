From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is the koboldcpp package on both 26.05 and unstable stuck at 1.110 instead of the newest?
Date: Sun, 23 Aug 2026 09:57:12 +0000
Message-ID: <555426.c5385406049@nixpkgs.nixlore.dev>
In-Reply-To: <555426@nixpkgs.nixlore.dev>
References: <555426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555426#issuecomment-5385406049
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I missed this issue

I already had #537338 open, which originally had the same update to 1.119 along with a refactor

Since #555450 was merged, I rebased my PR (https://github.com/NixOS/nixpkgs/pull/537338). So now it just splits the CPU, CUDA, ROCm, Vulkan, and Metal builds into separate packages, fixes some runtime issues and missing deps, and adds install checks

From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Thu, 15 Oct 2026 08:49:34 +0000
Message-ID: <569770.c6188221504@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6188221504
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We generally avoid having multiple variants of packages in Nixpkgs unless it is absolutely necessary; typically when many packages need to depend on different versions of a dependency we will consider maintaining those versions alongside each other.
> 
> For leaf packages with little-to-no dependents, we prefer to have one canonical version packaged. This is much easier to maintain, and also less work for Hydra to build.

I agree with Matt here, only one version should remain, as `opencode`.

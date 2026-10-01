From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbsd.make: fix broken build for linux
Date: Thu, 01 Oct 2026 06:33:24 +0000
Message-ID: <565687.c5926050825@nixpkgs.nixlore.dev>
In-Reply-To: <565687@nixpkgs.nixlore.dev>
References: <565687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565687#issuecomment-5926050825
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 there is also "make minimal" but in general we want the build tools available on Linux for cross.

@ArtifyCZ Can you see about upstreaming this fix? It is best to not accumulate patches in Nixpkgs. I suspect upstream will want the conditions to be more precise than "not Linux", which isn't self-documenting, and that's good too.

Also, btw, I have code bumping to the latest NetBSD version. I'll go get that ready.

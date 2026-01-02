From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zfp with cuda, a dependency of freecad
Date: Fri, 02 Jan 2026 22:30:35 +0000
Message-ID: <475536.c3706352379@nixpkgs.nixlore.dev>
In-Reply-To: <475536@nixpkgs.nixlore.dev>
References: <475536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475536#issuecomment-3706352379
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't run cuda and thus can't really test all of this stuff. I thought cuda was just generally broken with gcc 15 though?

Imo the compatibility is not a concern unless libgcc is a runtime dependency. If you add a `disallowedReferences` for libgcc, i don't think pinning gcc 14 for cuda would cause issues in other places. I am more worried about cleaning it all up later once this is fixed properly.

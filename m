From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl-jstest: 2018-06-15 -> 0.2.2-unstable-2025-03-27
Date: Sat, 01 Nov 2025 12:55:18 +0000
Message-ID: <455307.r3407526585@nixpkgs.nixlore.dev>
In-Reply-To: <455307@nixpkgs.nixlore.dev>
References: <455307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455307#pullrequestreview-3407526585
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I mean, i am not opposed to merging this as-is.

*However*: We should consider removing the SDL1 functionality, see also https://github.com/Grumbel/sdl-jstest/blob/917d27b3b45a335137bd2c8597f8bcf2bac8a569/CMakeLists.txt#L29-L30

It makes little sense to build both the sdl1 and sdl2 versions if sdl1 is just the SDL-compat package. I am happy to merge a follow-up along those lines though, for now the cmake fix is probably more relevant.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>

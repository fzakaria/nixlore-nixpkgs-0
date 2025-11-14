From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: Fix Windows pthread handling
Date: Fri, 14 Nov 2025 15:47:56 +0000
Message-ID: <457066.c3533383793@nixpkgs.nixlore.dev>
In-Reply-To: <457066@nixpkgs.nixlore.dev>
References: <457066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457066#issuecomment-3533383793
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. There are two ways to do that. 

1. Add a `rust.rustcTargetSpec` that specifies such a thing for mingwW64. 
2. Patch rustc to add the linker flags for the mingw target

Which is preferred?

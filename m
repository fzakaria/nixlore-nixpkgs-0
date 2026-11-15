From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use generic builder for toolchain
Date: Sun, 15 Nov 2026 01:07:43 +0000
Message-ID: <588386.r5908346054@nixpkgs.nixlore.dev>
In-Reply-To: <588386@nixpkgs.nixlore.dev>
References: <588386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588386#pullrequestreview-5908346054
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really know enough about the needs of building the compiler to give good specific feedback. All I can say is I am a big proponent of `lib.extendMkDerivation` rather than callPackage overrides.

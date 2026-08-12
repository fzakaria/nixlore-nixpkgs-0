From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfp: remove `cudatoolkit`, modernize
Date: Wed, 12 Aug 2026 10:52:15 +0000
Message-ID: <551647.c5265729944@nixpkgs.nixlore.dev>
In-Reply-To: <551647@nixpkgs.nixlore.dev>
References: <551647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551647#issuecomment-5265729944
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd appreciate it if you kept the commit - I have a huge stack of my own PRs for low-level packages I'm working through at the moment, so my commit for this one would probably be lost. 

My CMake comment is definitely optional, but updating the way the arrays get appended to would be really nice; not having to use `...Array` workarounds in bash code is one of the perks of structuredAttrs.

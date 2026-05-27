From: "sebschmi" <sebschmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake: SIGILL on x86_64
Date: Wed, 27 May 2026 05:52:25 +0000
Message-ID: <520396.c4551768189@nixpkgs.nixlore.dev>
In-Reply-To: <520396@nixpkgs.nixlore.dev>
References: <520396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520396#issuecomment-4551768189
X-GitHub-Login: sebschmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand. If this is a general problem with NixOS, then I'd propose doing one of three things:
* running the whole x86-64 hydra stack with qemu or so, disabling all cpu features,
* modifying the core NixOS tools to check every x86-64 binary for illegal instructions by default, or
* agreeing with the community that generic x86-64 support is not a goal of the NixOS project, but instead that each package only needs to build on some x86-64 processor with feature flags decided by the package maintainer.

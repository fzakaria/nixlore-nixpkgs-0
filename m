From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Tue, 27 Jan 2026 16:51:28 +0000
Message-ID: <470035.c3806315184@nixpkgs.nixlore.dev>
In-Reply-To: <470035@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#issuecomment-3806315184
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that that'd be a lot nicer, however Intel LLVM does not play nice with standalone builds (and they currently don't intend on supporting them).
I previously experimented with patching in support for standalone. It requires brittle patches to CMake (many of which are not very upstream-able). Last I tried, I could get the majority to compile, but had runtime path issues I couldn't manage to work around.

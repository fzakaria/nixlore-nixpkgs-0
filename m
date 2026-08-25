From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] llvmPackages.*: enable strict Deps, enable structuredAttrs
Date: Tue, 25 Aug 2026 09:18:52 +0000
Message-ID: <553112.c5408220564@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112#issuecomment-5408220564
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterwaller-arm I hate to ask, but could you perhaps try to build rustc on staging, without my PR? Just to see if the update to 1.98.0 is fine on Darwin. In my experience a rustc build is at least a lot faster than llvm + clang.
Alternatively, maybe @Patryk27 can try on Friday?

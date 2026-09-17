From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] patch-shebangs.sh: fail / warn on unpatched shebangs
Date: Thu, 17 Sep 2026 10:12:01 +0000
Message-ID: <564161.c5712637018@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161#issuecomment-5712637018
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently testing a `clang-tools` build with a slightly more strict version of this PR, where failing to patch a shebang is an error, just to see what falls out. I think it might be a good idea in principle, but I'm a bit worried about the immediate breakage (even apart from `strictDeps` - while I unfortunately missed some cases where shebangs became unpatched, I've also encountered scripts in the wild that were unpatched already).

From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] llvmPackages.*: enable strict Deps, enable structuredAttrs
Date: Wed, 16 Sep 2026 08:08:45 +0000
Message-ID: <553112.c5694201691@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112#issuecomment-5694201691
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> regression of switching from substituteAll to substitute.

That is not the failure mechanism, it's the introduction of `strictDeps`, after which bash is only added implicitly to the `nativeBuildInputs` and `buildInputs` no longer has a shell to point the shebang at.

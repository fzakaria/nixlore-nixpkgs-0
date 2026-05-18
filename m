From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: do not leak outputName out of loop
Date: Mon, 18 May 2026 13:29:57 +0000
Message-ID: <521547.c4478174204@nixpkgs.nixlore.dev>
In-Reply-To: <521547@nixpkgs.nixlore.dev>
References: <521547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521547#issuecomment-4478174204
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not yet - my build machine is otherwise occupied at the moment and I wanted to hear from a reviewer first if this change made sense in the first place :)

Edit: starting a build of `sudo`, which itself has `__structuredAttrs` enabled and multiple outputs, and has a decent dependency tree.

From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] tcl*: enable strictDeps and structuredAttrs, modernize
Date: Thu, 13 Aug 2026 23:10:50 +0000
Message-ID: <551143.c5287421383@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143#issuecomment-5287421383
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to resolve merge conflict for `expect`.
Note that `expect` now already has `strictDeps` and `__structuredAttrs` enabled before this PR is applied, so that is one vital package that won't actually change; it's now mostly the `tcl` interpreter change that causes rebuilds I think.

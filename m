From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDubPackage: fix flag arrays not being expanded correctly
Date: Tue, 03 Feb 2026 11:42:41 +0000
Message-ID: <486535.c3840818558@nixpkgs.nixlore.dev>
In-Reply-To: <486535@nixpkgs.nixlore.dev>
References: <486535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486535#issuecomment-3840818558
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat related to https://github.com/NixOS/nixpkgs/issues/205690 - perhaps you could migrate the dub infrastructure to `__structuredAttrs = true;` instead, in which case the flags are actual arrays.

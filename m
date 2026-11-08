From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: fix build with sys lib, modernize
Date: Sun, 08 Nov 2026 14:34:38 +0000
Message-ID: <584958.c6722779026@nixpkgs.nixlore.dev>
In-Reply-To: <584958@nixpkgs.nixlore.dev>
References: <584958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584958#issuecomment-6722779026
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't `strictDeps` also worth adding with `__structuredAttrs`?

It's set by default in `buildRustPackage`. But generally yes.

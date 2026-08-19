From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeTextFile: enable strictDeps, enable structuredAttrs
Date: Wed, 19 Aug 2026 14:03:06 +0000
Message-ID: <553372.c5343238514@nixpkgs.nixlore.dev>
In-Reply-To: <553372@nixpkgs.nixlore.dev>
References: <553372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553372#issuecomment-5343238514
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plain `writeTextFile` + `postBuild` doesn't seem to exist in nixpkgs, but I need to check code paths running through `makeShellApplication` (the `writeText*` variants don't pass arbitrary attrsets).

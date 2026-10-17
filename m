From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] treewide: transition away from unittestFlagsArray
Date: Sat, 17 Oct 2026 13:30:13 +0000
Message-ID: <572090.c6234460192@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090#issuecomment-6234460192
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to fix merge conflicts, `fetchPypi` no longer inherits its `pname` from `finalAttrs` (where I added `finalAttrs`).

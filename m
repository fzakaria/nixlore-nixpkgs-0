From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: enable structuredAttrs, use strictDeps, modernize
Date: Fri, 14 Aug 2026 11:02:13 +0000
Message-ID: <551628.c5292559153@nixpkgs.nixlore.dev>
In-Reply-To: <551628@nixpkgs.nixlore.dev>
References: <551628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551628#issuecomment-5292559153
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, that PR actually covers everything - I actually didn't need to add `strictDeps` here because `buildPythonApplication` already sets that.

From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strace: enable strictDeps, enable structuredAttrs
Date: Sun, 16 Aug 2026 09:59:17 +0000
Message-ID: <551454.c5306859270@nixpkgs.nixlore.dev>
In-Reply-To: <551454@nixpkgs.nixlore.dev>
References: <551454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551454#issuecomment-5306859270
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to fix the shebang of `$out/bin/strace-log-merge` - the output now has the same CA hash (when `separateDebugInfo` is disabled).

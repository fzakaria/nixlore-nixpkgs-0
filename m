From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: enable strictDeps, enable structuredAttrs
Date: Mon, 24 Aug 2026 22:36:28 +0000
Message-ID: <551850.c5402423990@nixpkgs.nixlore.dev>
In-Reply-To: <551850@nixpkgs.nixlore.dev>
References: <551850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551850#issuecomment-5402423990
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, `configureFlags` is treated incorrectly now that `__structuredAttrs` is enabled; testing a fix.

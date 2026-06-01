From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tango-icon-theme: enable strictDeps and structuredAttrs, use SRI hash
Date: Mon, 01 Jun 2026 20:09:47 +0000
Message-ID: <526292.c4596094159@nixpkgs.nixlore.dev>
In-Reply-To: <526292@nixpkgs.nixlore.dev>
References: <526292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526292#issuecomment-4596094159
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I observe this difference? The outputs are the same and the logs are the same (modulo output paths)?

Do we need `librsvg` in both then? `rsvg-convert` that runs at build time should be native, right?

From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: only wrap out/$outputBin by default
Date: Mon, 08 Jun 2026 13:37:56 +0000
Message-ID: <526688.c4649543918@nixpkgs.nixlore.dev>
In-Reply-To: <526688@nixpkgs.nixlore.dev>
References: <526688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526688#issuecomment-4649543918
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should also allow https://github.com/NixOS/nixpkgs/pull/479011 to be reverted. That package has `separateDebugInfo` enabled, which adds `"debug"` to `outputs`, causing the executable not to be wrapped.

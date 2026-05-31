From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{shiboken6{,-generator},pyside6}: enable strictDeps, structuredAttrs, fix cross
Date: Sun, 31 May 2026 13:03:00 +0000
Message-ID: <526288.c4586764087@nixpkgs.nixlore.dev>
In-Reply-To: <526288@nixpkgs.nixlore.dev>
References: <526288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526288#issuecomment-4586764087
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although these packages share some similarities, I also noticed some differences that seem accidental, e.g. the way python is called in `postInstall` - would it be worth to have that straightened out (by someone who is more familiar with these packages than I)?

From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tesserocr: drop superfluous patch
Date: Fri, 13 Feb 2026 21:06:38 +0000
Message-ID: <488827.c3899464681@nixpkgs.nixlore.dev>
In-Reply-To: <488827@nixpkgs.nixlore.dev>
References: <488827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488827#issuecomment-3899464681
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda The build is still broken and may depend on an update to `leptonica` (moving it to `1.87.0`).

So it's blocked by this PR: https://github.com/NixOS/nixpkgs/pull/445211

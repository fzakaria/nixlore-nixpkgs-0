From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisp: init at 1.6.1
Date: Thu, 08 Oct 2026 21:00:30 +0000
Message-ID: <542081.c6068961396@nixpkgs.nixlore.dev>
In-Reply-To: <542081@nixpkgs.nixlore.dev>
References: <542081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542081#issuecomment-6068961396
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put a clarification in the comment that you linked: new packages do need `__structuredAttrs = true;` for now, until the Python update has landed on master, because `nixpkgs-vet` won't allow new packages that don't have it enabled.

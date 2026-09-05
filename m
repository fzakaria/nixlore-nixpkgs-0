From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule.goModules: enable strictDeps, __structuredAttrs
Date: Sat, 05 Sep 2026 21:15:45 +0000
Message-ID: <555294.c5554834928@nixpkgs.nixlore.dev>
In-Reply-To: <555294@nixpkgs.nixlore.dev>
References: <555294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555294#issuecomment-5554834928
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing with a similar commit on my testing branch, but not extensively yet, and only together with `__structuredAttrs` on the outer `buildGoModules` as well. I'd missed this PR (obviously) but doing `goModules` first and separately seems smart. I'll try to take a more in-depth look soon.

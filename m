From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDubPackage: fix flag arrays not being expanded correctly
Date: Wed, 04 Feb 2026 09:35:19 +0000
Message-ID: <486535.c3846346884@nixpkgs.nixlore.dev>
In-Reply-To: <486535@nixpkgs.nixlore.dev>
References: <486535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486535#issuecomment-3846346884
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the current solution work with and without `__structuredAttrs`?

If you mean the solution in master right now, no; with this fix, it does seem to work with and without `__structuredAttrs` from looking at the code and a quick test. `concatTo` does the right thing in both situations.

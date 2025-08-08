From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djview: 4.12 -> 4.12.3
Date: Fri, 08 Aug 2025 09:56:54 +0000
Message-ID: <431309.c3167288999@nixpkgs.nixlore.dev>
In-Reply-To: <431309@nixpkgs.nixlore.dev>
References: <431309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431309#issuecomment-3167288999
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested good on aarch64-darwin with bash 5.2 as the builder; see:
- https://github.com/NixOS/nixpkgs/issues/431934

This issue is darwin-only and already appeared before the version bump, so merging this patch first before resolving the darwin issue (which might be tricky).

@NixOS/nixpkgs-merge-bot merge

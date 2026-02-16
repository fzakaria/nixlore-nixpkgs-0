From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] busybox: backport some security fixes
Date: Mon, 16 Feb 2026 17:56:20 +0000
Message-ID: <491076.c3909807631@nixpkgs.nixlore.dev>
In-Reply-To: <491076@nixpkgs.nixlore.dev>
References: <491076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491076#issuecomment-3909807631
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bypassed the rebuild check here so this could be batched with https://github.com/NixOS/nixpkgs/pull/491104.  @NixOS/nixpkgs-ci wondering if there should be a better way to do that than bypassing the check?  (I didn't see one.)

This is also convincing me that we should just have staging-nixos-25.11, though.

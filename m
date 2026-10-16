From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/wrappers: enforce target executable is ELF"
Date: Fri, 16 Oct 2026 20:35:46 +0000
Message-ID: <570085.c6224208310@nixpkgs.nixlore.dev>
In-Reply-To: <570085@nixpkgs.nixlore.dev>
References: <570085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570085#issuecomment-6224208310
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reminder for everyone running into it and fixing it: Fixes should get backported. This change is not on release-26.05 because it'd break stuff, but the fixes of stuff that was broken on unstable fix security issues that should not stay unaddressed on stable. So please backport your fixes.

From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: split out modular services options to a separate section
Date: Fri, 10 Jul 2026 19:49:57 +0000
Message-ID: <519015.rc3561591143@nixpkgs.nixlore.dev>
In-Reply-To: <519015.rc3541612013@nixpkgs.nixlore.dev>
References: <519015@nixpkgs.nixlore.dev> <519015.rc3541612013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519015#discussion_r3561591143
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/modular-services-bundled.nix b/pkgs/top-level/modular-services-bundled.nix

Actually no, this is truly a bad idea as your would be ending up evaling the entire nixpkgs.

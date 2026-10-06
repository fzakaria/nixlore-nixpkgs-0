From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix argument list too long errors
Date: Tue, 06 Oct 2026 19:07:28 +0000
Message-ID: <548791.rc4199389919@nixpkgs.nixlore.dev>
In-Reply-To: <548791.rc3707017020@nixpkgs.nixlore.dev>
References: <548791@nixpkgs.nixlore.dev> <548791.rc3707017020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548791#discussion_r4199389919
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/gcc-collect-no-env-var.patch b/pkgs/development/compilers/gcc/patches/gcc-collect-no-env-var.patch

Ah, I guess we need `gcc` for `curl` for `fetchpatch`.

Maybe gating for a specific version (like 14+ (?)) could help.

But I guess leaving it vendored is fine too.

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 11:31:54 +0000
Message-ID: <433057.c3178934213@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3178934213
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK zstd support was introduced when nix moved to libarchive, which was in 2.4.

Oh, OK. Then it's very confusing why the bump for related minver appears in the release notes for NixOS 24.11, which is well beyond the release of Nix 2.4, right? Maybe it was only backported to 2.3 that late.

I'll scratch that example, although the general argument probably is still valid with so many intermediate versions not being tested explicitly.

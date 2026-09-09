From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging-26.05] pcre2: 10.46 -> 10.48
Date: Wed, 09 Sep 2026 05:49:07 +0000
Message-ID: <560233.c5596482572@nixpkgs.nixlore.dev>
In-Reply-To: <560233@nixpkgs.nixlore.dev>
References: <560233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560233#issuecomment-5596482572
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes in upstream announcements look quite suitable for picking; maybe we could add `--disable-symvers` to not add symbol versioning in this update, though I don't expect it would be a breaking change in some situation really.  Maybe the addition of structuredAttrs and strictDeps could be a minor risk to some nixpkgs consumers which override pcre2 (finalAttrs doesn't seem risky to me).

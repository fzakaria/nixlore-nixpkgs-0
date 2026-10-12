From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcec: split outputs
Date: Mon, 12 Oct 2026 18:11:32 +0000
Message-ID: <570484.c6129930532@nixpkgs.nixlore.dev>
In-Reply-To: <570484@nixpkgs.nixlore.dev>
References: <570484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570484#issuecomment-6129930532
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @psmedianator! I missed this during review, but yeah, since this is a "lib" package we should install libraries to `$out` and binary files to `$bin` (like we do for `libxslt`)

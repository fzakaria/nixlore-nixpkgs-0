From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: fix read past NUL
Date: Tue, 04 Aug 2026 23:57:43 +0000
Message-ID: <541663.rc3716987346@nixpkgs.nixlore.dev>
In-Reply-To: <541663.rc3639190840@nixpkgs.nixlore.dev>
References: <541663@nixpkgs.nixlore.dev> <541663.rc3639190840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541663#discussion_r3716987346
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-binary-wrapper/combination/combination.c b/pkgs/test/make-binary-wrapper/combination/combination.c

Agreed on all points.
IMO the output comparison tests should be removed, but that is orthogonal to fixing the bug this PR is fixing.

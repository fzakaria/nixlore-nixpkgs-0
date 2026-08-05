From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: fix read past NUL
Date: Wed, 05 Aug 2026 11:56:14 +0000
Message-ID: <541663.rc3720337779@nixpkgs.nixlore.dev>
In-Reply-To: <541663.rc3639190840@nixpkgs.nixlore.dev>
References: <541663@nixpkgs.nixlore.dev> <541663.rc3639190840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541663#discussion_r3720337779
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-binary-wrapper/combination/combination.c b/pkgs/test/make-binary-wrapper/combination/combination.c

I see now that we *also* test the behaviour of the wrapper in addition to its contents, so this is fine. I was just confused.

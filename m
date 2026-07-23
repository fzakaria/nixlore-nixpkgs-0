From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: fix read past NUL
Date: Thu, 23 Jul 2026 15:07:56 +0000
Message-ID: <541663.rc3639190840@nixpkgs.nixlore.dev>
In-Reply-To: <541663.patch.d75cae80fa4a@nixpkgs.nixlore.dev>
References: <541663@nixpkgs.nixlore.dev> <541663.patch.d75cae80fa4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541663#discussion_r3639190840
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-binary-wrapper/combination/combination.c b/pkgs/test/make-binary-wrapper/combination/combination.c

Why are you duplicating the implementation (of `is_surrounded_by_sep` and `set_env_prefix`) into the tests? Testing the binary wrapper should be done in Bash anyway, not C.

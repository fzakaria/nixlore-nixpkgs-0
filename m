From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rusty-v8: generalize and adopt it for all packages requiring rusty-v8 where feasible
Date: Wed, 08 Jul 2026 10:59:28 +0000
Message-ID: <533935.c4914091364@nixpkgs.nixlore.dev>
In-Reply-To: <533935@nixpkgs.nixlore.dev>
References: <533935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533935#issuecomment-4914091364
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anything to think about to keep the infrastructure impact small?

Getting explicit top-level attributes for these is nice.  The counts multiplied by the provided times don't seem too bad, so it's mostly a judgement of whether it's worth it.  Note that output size also matters, as we store all those compressed results in AWS S3 for years currently (and rebuilds happen a few times per month per maintained branch).

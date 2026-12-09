From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awscrt: link system aws libraries
Date: Wed, 09 Dec 2026 09:45:59 +0000
Message-ID: <596784.r6257758103@nixpkgs.nixlore.dev>
In-Reply-To: <596784@nixpkgs.nixlore.dev>
References: <596784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596784#pullrequestreview-6257758103
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`AWS_CRT_BUILD_USE_SYSTEM_LIBS` implies `AWS_CRT_BUILD_USE_SYSTEM_LIBCRYPTO`, which is good.
No checks on pypi or github that i can see, which is slightly annoying.
Removing the added libraries here does make the build fail, implying these libraries are indeed picked up. Thanks!

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>

From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fribidi: 1.0.16 -> 1.0.17, modernize, adopt
Date: Sun, 27 Sep 2026 08:57:32 +0000
Message-ID: <567373.c5854422398@nixpkgs.nixlore.dev>
In-Reply-To: <567373@nixpkgs.nixlore.dev>
References: <567373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567373#issuecomment-5854422398
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the release notes:
> Fixed a stack buffer overflow when parsing character-set equivalence
tables, and an out-of-bounds read on trailing '_' in charset data.

adding backport/security

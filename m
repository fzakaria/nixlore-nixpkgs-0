From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentx: fix build with cmake4
Date: Sat, 01 Nov 2025 12:37:55 +0000
Message-ID: <455753.r3407521010@nixpkgs.nixlore.dev>
In-Reply-To: <455753@nixpkgs.nixlore.dev>
References: <455753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455753#pullrequestreview-3407521010
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Came accross this failure in https://github.com/NixOS/nixpkgs/pull/457112#issuecomment-3473050789.
Diff lgtm, opentx builds and runs on `x86_64-linux`. No upstream patches for cmake 4 compat, so `--replace-fail` is reasonable. Thank you :)

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>

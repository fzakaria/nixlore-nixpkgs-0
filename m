From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {,skia-}aseprite: fix build
Date: Fri, 02 Jan 2026 23:02:46 +0000
Message-ID: <475963.r3624028655@nixpkgs.nixlore.dev>
In-Reply-To: <475963@nixpkgs.nixlore.dev>
References: <475963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475963#pullrequestreview-3624028655
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

failing replace is pretty clear, and the build does succeed when removing this replace. Tested build on aarch64 and x86_64-linux, i'll take the silly little drawings as proof it also runs.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>

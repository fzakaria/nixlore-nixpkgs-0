From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: fix build with sys libs
Date: Sun, 08 Nov 2026 20:33:29 +0000
Message-ID: <585039.r5819550960@nixpkgs.nixlore.dev>
In-Reply-To: <585039@nixpkgs.nixlore.dev>
References: <585039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585039#pullrequestreview-5819550960
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built on x86_64-linux, and the binary seems to run fine. dependencies linked look good with `ldd`. didn't do meaningful runtime testing since this package seems to require some setup, but going with the maintainer on this one.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>

From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixtract: fix system libs
Date: Sat, 31 Oct 2026 15:15:33 +0000
Message-ID: <577213.r5723503493@nixpkgs.nixlore.dev>
In-Reply-To: <577213@nixpkgs.nixlore.dev>
References: <577213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577213#pullrequestreview-5723503493
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built on x86_64-linux, `ldd` shows that it's linking to aws-lc, and running the program in a flake-using repo seems okay. thanks!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>

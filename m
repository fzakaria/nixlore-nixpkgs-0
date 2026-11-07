From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghr-cli: use system sqlite
Date: Sat, 07 Nov 2026 23:22:41 +0000
Message-ID: <584532.r5815536115@nixpkgs.nixlore.dev>
In-Reply-To: <584532@nixpkgs.nixlore.dev>
References: <584532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584532#pullrequestreview-5815536115
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

upstream does pull in sqlite, `ldd` on the built binary (x86_64-linux) shows the dependency, and the binary seems to run fine. thanks!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>

From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx{Stable,Mainline}: add patch for CVE-2026-9256
Date: Sun, 24 May 2026 00:49:29 +0000
Message-ID: <523267.r4351622465@nixpkgs.nixlore.dev>
In-Reply-To: <523267@nixpkgs.nixlore.dev>
References: <523267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523267#pullrequestreview-4351622465
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Diff is identical to my testing earlier, where everything looked good, and `nginx`, `nginx.tests`, `nginxMainline`, and `nginxMainline.tests` build on x86_64-linux and aarch64-linux (with the exception of `nixosTests.nginx-etag`, which times out on aarch64-linux, but I think that's just because my builder is a pi).

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>

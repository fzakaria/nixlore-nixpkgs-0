From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspell: 0.60.8.2 -> 0.60.8.3
Date: Mon, 09 Nov 2026 02:18:22 +0000
Message-ID: <580681.r5820960005@nixpkgs.nixlore.dev>
In-Reply-To: <580681@nixpkgs.nixlore.dev>
References: <580681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580681#pullrequestreview-5820960005
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built `aspell` on all three major platforms and `aspell.tests` on {x86_64,aarch64}-linux. also read through the upstream diff, which looks good and low-risk to me.

ostensibly fixes CVE-2026-75818, CVE-2026-75819, and CVE-2026-75820, so we'll mark for backport, but honestly they all look very low risk and not a huge deal to me.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>

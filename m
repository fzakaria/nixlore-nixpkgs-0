From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: use brotli from nixpkgs instead of vendored copy
Date: Wed, 28 Oct 2026 17:14:55 +0000
Message-ID: <579247.c6475666184@nixpkgs.nixlore.dev>
In-Reply-To: <579247@nixpkgs.nixlore.dev>
References: <579247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579247#issuecomment-6475666184
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I force pushed it back to what it was before the "all" change. It seems like replacing all vendoring is more complicated, I agree it should be saved for another PR. I think it's a great goal to strive for, and might do well with some wider nixpkgs discourse too.

Glad 10+ added `--with-system-libs`, though I feel like we could get it working for <10 too. Maybe the next PR in this series should do it for 10+, since it seems to have a nice public API, and after that we can look for the patchier ways to fix it for <10.

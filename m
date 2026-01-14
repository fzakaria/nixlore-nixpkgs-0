From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs: drop
Date: Wed, 14 Jan 2026 12:22:43 +0000
Message-ID: <479934.c3749320547@nixpkgs.nixlore.dev>
In-Reply-To: <479934@nixpkgs.nixlore.dev>
References: <479934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479934#issuecomment-3749320547
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm the author of `ecryptfs-helper` & and I originally worked on the `ecryptfs` NixOS integration as I needed it to migrate to NixOS in 2015. I think this is a reasonable change. We're sadly not getting a clear message from upstream, but it seems kernel maintainers are talking about [deprecating ecryptfs](https://lore.kernel.org/lkml/ZyKf6ZSZrETI+4%2FS@redbud/T/#u). I worry this might leave some users with unmountable homes but I guess the beauty of NixOS is it's easy to reboot on the previous OS version to recover your files and migrate them to `fscrypt` or whatever. Anyway, LGTM.

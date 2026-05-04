From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add extra substitution for `bashcompletiondir` in M4 script
Date: Mon, 04 May 2026 21:20:55 +0000
Message-ID: <516228.c4374571250@nixpkgs.nixlore.dev>
In-Reply-To: <516228@nixpkgs.nixlore.dev>
References: <516228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516228#issuecomment-4374571250
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the test I just did was a plain NixOS config, no special kernel, just building the ZFS package from source on the attribute `config.boot.zfs.package`. This is reproducible against my personal machines, and on my work config.

From: "konekohana" <konekohana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ntp: incorrect default ntpd configuration with four pool entries
Date: Fri, 07 Nov 2025 17:33:54 +0000
Message-ID: <459218.c3503838143@nixpkgs.nixlore.dev>
In-Reply-To: <459218@nixpkgs.nixlore.dev>
References: <459218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459218#issuecomment-3503838143
X-GitHub-Login: konekohana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having a separate `services.ntp.pools` option sounds good to me and was my first thought when I wanted to have `pool` instead of `server`, but then I found the PR for `ntpd-rs` and copied that for convenience since it was already an accepted solution at the time.

@SFrijters Should I try to implement that and open a pull request? I'd be happy to try at least ^^

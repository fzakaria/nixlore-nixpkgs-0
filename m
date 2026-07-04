From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-unwrapped: init at 1.19.4
Date: Sat, 04 Jul 2026 12:17:24 +0000
Message-ID: <510892.c4881965175@nixpkgs.nixlore.dev>
In-Reply-To: <510892@nixpkgs.nixlore.dev>
References: <510892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510892#issuecomment-4881965175
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased on master, updated to 1.18.3 and switched to nodejs-slim.

I just noticed, for some reason the build throws `ERR_PNPM_LOCKFILE_CONFIG_MISMATCH` on x86_64-linux, while it works fine on aarch64-linux... Oo

This gets printed only on x86_64-linux:
`"userAgent": "pnpm/11.9.0 npm/? node/v24.16.0 linux x64"`
So seems to be because it uses the wrong pnpm version, but I have no clue why it does that

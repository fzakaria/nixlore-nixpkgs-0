From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-unwrapped: init at 1.19.4
Date: Sat, 04 Jul 2026 12:26:31 +0000
Message-ID: <510892.c4881989078@nixpkgs.nixlore.dev>
In-Reply-To: <510892@nixpkgs.nixlore.dev>
References: <510892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510892#issuecomment-4881989078
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, because I didn't add the pnpm override to fetchPnpmDeps. Not sure why it behaved differently per platform, but this fixed it.

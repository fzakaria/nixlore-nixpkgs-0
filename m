From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel updates for 2026-01-30
Date: Fri, 30 Jan 2026 13:46:52 +0000
Message-ID: <485272.c3823849648@nixpkgs.nixlore.dev>
In-Reply-To: <485272@nixpkgs.nixlore.dev>
References: <485272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485272#issuecomment-3823849648
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC the plan was waiting for 6.19 first and then change the default to 6.18. 

~~Probably need to change the zfs default (2.3 -> 2.4) as well, currently 2.3 doesn't support 6.18.~~ Was done in https://github.com/NixOS/nixpkgs/commit/65b1a2fcbcaa40a5be1839e89bf7675bd86ee735

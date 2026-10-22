From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Thu, 22 Oct 2026 22:22:36 +0000
Message-ID: <576986.c6352609186@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#issuecomment-6352609186
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that just changes the fallback certificate bundle, xray *should* be using the system CA store on all Nix systems.

Still good to keep packages up-to-date, but I don't think this bump is "essential security vuln fix for all cases".

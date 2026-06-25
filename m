From: "vmfunc" <vmfunc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsdump: fix buffer overflow crash
Date: Thu, 25 Jun 2026 22:24:05 +0000
Message-ID: <533325.c4804680249@nixpkgs.nixlore.dev>
In-Reply-To: <533325@nixpkgs.nixlore.dev>
References: <533325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533325#issuecomment-4804680249
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sent it up to linux-xfs just now, cc'd u + cem.

lmk if anyone on the list wants it reworded n ill spin a v2. once it lands upstream the hardeningDisable here can come out (or swap to patches = [ ./... ] in the meantime if u'd rather kill the fortify-off now, ur call)

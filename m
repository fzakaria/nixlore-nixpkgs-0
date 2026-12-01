From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 3.1.0 -> 3.2.0
Date: Tue, 01 Dec 2026 03:15:43 +0000
Message-ID: <595575.c7299516279@nixpkgs.nixlore.dev>
In-Reply-To: <595575@nixpkgs.nixlore.dev>
References: <595575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595575#issuecomment-7299516279
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new Connect feature requires AF_NETLINK to work for private LAN streaming; without it, `/api/connect` returns `lanHints = []`, which forces local client to go through their web rendezvous address. (Hint for a regression test: reading this API endpoint could be a good signal to validate it works.)

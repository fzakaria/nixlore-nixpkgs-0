From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Fri, 10 Apr 2026 11:14:48 +0000
Message-ID: <502388.r4089202938@nixpkgs.nixlore.dev>
In-Reply-To: <502388@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#pullrequestreview-4089202938
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

ot-br does not support nftables, what will happen if you try to enable this on a system with nftables? 
will it error (i suspect it will)? 

if it is explicitly not supported (it appears to communicate with iptables directly), we ought to have an assert on enabling this module at all if ntftables is being used

https://github.com/openthread/ot-br-posix/issues/1675,

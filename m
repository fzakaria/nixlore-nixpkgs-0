From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs-client: add dns_resolver entry to request-key.conf
Date: Mon, 03 Nov 2025 11:11:38 +0000
Message-ID: <455207.c3479993820@nixpkgs.nixlore.dev>
In-Reply-To: <455207@nixpkgs.nixlore.dev>
References: <455207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455207#issuecomment-3479993820
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nfs4` tests succeed; `nfs3` tests are currently broken on master.
Tested the referral mechanism with an external test (passes; referrals now work with name resolution).

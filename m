From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/sshguard: fix, various improvements, add nixos tests
Date: Wed, 29 Jul 2026 02:04:00 +0000
Message-ID: <453278.c5111942555@nixpkgs.nixlore.dev>
In-Reply-To: <453278@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278#issuecomment-5111942555
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Necoro: thank you for testing it out, sorry for the ping after being idle for so long. I've fixed the slice issue, and disabled `PrivateUsers` for `sshguard.service`. However, it would be nice if we could test for this issue in the nftables (I assume this is what you meant by nft) variant of the test.

The nftables test variant passed both before and after the `PrivateUsers` change, and I haven't been able to reproduce your issue. Do you remember roughly how you triggered the netlink error?

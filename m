From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: remove unnecessary capabilities
Date: Wed, 11 Feb 2026 21:48:23 +0000
Message-ID: <479292.c3887405282@nixpkgs.nixlore.dev>
In-Reply-To: <479292@nixpkgs.nixlore.dev>
References: <479292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479292#issuecomment-3887405282
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think that is a security issue or that fixes one like a CVE or a concrete one, we just improve general hardening here.

Hi,
That's not exactly it; there's a security warning about the new version of SSSD.
That's what this PR addresses.
It's about complying with SSSD (as much as possible).
PS : 
That's why I added the security tag.
But it's not actually related to a CVE, but simply to a security message.

Best Regards

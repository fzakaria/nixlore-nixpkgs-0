From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault-bin: 1.20.0 -> 1.20.1
Date: Thu, 07 Aug 2025 08:25:15 +0000
Message-ID: <431093.c3163062384@nixpkgs.nixlore.dev>
In-Reply-To: <431093@nixpkgs.nixlore.dev>
References: <431093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431093#issuecomment-3163062384
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes CVE-2025-6000, CVE-2025-6011, CVE-2025-6004, CVE-2025-6014, CVE-2025-6037 and CVE-2025-6015.

For the nixpkgs Vault maintainers: this should also be updated to 1.20.2 due to https://discuss.hashicorp.com/t/hcsec-2025-22-multiple-vulnerabilities-impacting-hashicorp-vault-and-vault-enterprise/76096 / https://cyata.ai/blog/cracking-the-vault-how-we-found-zero-day-flaws-in-authentication-identity-and-authorization-in-hashicorp-vault/
We will also need to find a solution for the stable branch.

From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: add SEV-SNP support
Date: Tue, 24 Nov 2026 17:38:17 +0000
Message-ID: <590802.r6044327406@nixpkgs.nixlore.dev>
In-Reply-To: <590802@nixpkgs.nixlore.dev>
References: <590802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590802#pullrequestreview-6044327406
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

~~I agree with @DDoSolitary~~

**UPDATED, typo:** I agree with @adamcstephens - we should only build with the default features and additional features should be provided by downstream consumers via `.overrideAttrs`. Further:

1) fw_cfg will soon be no longer a cargo feature but just be a built in functionality
2) sev-snp needs further hardware capabilities and soon there will be again a tdx feature which by definition is mutual exclusive with sev-snp

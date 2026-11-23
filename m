From: "DDoSolitary" <DDoSolitary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: add SEV-SNP support
Date: Mon, 23 Nov 2026 19:19:11 +0000
Message-ID: <590802.c7111426239@nixpkgs.nixlore.dev>
In-Reply-To: <590802@nixpkgs.nixlore.dev>
References: <590802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590802#issuecomment-7111426239
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and removed the --skip lines as the failing tests should have been fixed in v55.0. New tests in v55.0 need kvm but I don't have kvm capable aarch64 systems so only tested under x86_64-linux

From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Tue, 09 Jun 2026 03:39:00 +0000
Message-ID: <517991.c4655840939@nixpkgs.nixlore.dev>
In-Reply-To: <517991@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#issuecomment-4655840939
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think your `^` comment was pointing out that this no longer has initrd code, but needs something more generic? I made it `boot.tzpfms = { /* … */ }`

Ah, yea, that was meant to be added below [a previous comment](https://github.com/NixOS/nixpkgs/pull/517991#discussion_r3301774815) to reference it, but I guess the GitHub UI didn't keep the two together. I had suggested `boot.zfs.tzpfms`, but `boot.tzpfms` works I guess. Up to you.

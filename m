From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages: 6.12 -> 6.18
Date: Mon, 09 Feb 2026 08:33:35 +0000
Message-ID: <485549.c3870125123@nixpkgs.nixlore.dev>
In-Reply-To: <485549@nixpkgs.nixlore.dev>
References: <485549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485549#issuecomment-3870125123
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this marked as a draft?

Also, with 6.18 being the default and https://github.com/NixOS/nixpkgs/pull/488645/ merged, we should also finally remove the `boot.kernelPackages = ...` line in the bcachefs module in this PR.

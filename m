From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: use su from sudo-rs when enabled
Date: Sun, 01 Mar 2026 21:18:22 +0000
Message-ID: <495216.c3981047286@nixpkgs.nixlore.dev>
In-Reply-To: <495216@nixpkgs.nixlore.dev>
References: <495216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495216#issuecomment-3981047286
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes I can, using this pr applied on top of nixpkgs
> https://github.com/user-attachments/assets/bf71cfe4-ac90-4696-8a2a-634a954239fd
> It needs to be wrapped with mkSetuidRoot, you cant just run ./result/bin/su

Yes of course, I'm aware of the setuid wrappers. I'll look into it further tomorrow morning.

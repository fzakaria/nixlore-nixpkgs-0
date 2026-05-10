From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "nixos/nixpkgs.config: make use of the module defined in config.nix"
Date: Sun, 10 May 2026 20:40:59 +0000
Message-ID: <517762.c4416296707@nixpkgs.nixlore.dev>
In-Reply-To: <517762@nixpkgs.nixlore.dev>
References: <517762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517762#issuecomment-4416296707
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have quite a few jobs in the channel-blocking set (for the big channels).  You might break any of them, though these two in particular are relatively risky and should cover most of blocking eval issues, as they do a wide eval pass inside.  (which is why they're not cheap, too)

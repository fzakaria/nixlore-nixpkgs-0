From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ubootAppleM1: init at 2025.07
Date: Sat, 02 Aug 2025 20:13:27 +0000
Message-ID: <430267.c3146703095@nixpkgs.nixlore.dev>
In-Reply-To: <430267@nixpkgs.nixlore.dev>
References: <430267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430267#issuecomment-3146703095
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli 

Should we then ship a mainline uboot (which only has support for M1 machines and lacks things like multi-os support), or should we put this PR on hold until upstream uboot is better supported and the downstream patches are merged. It also seems to me we shouldn't ship a vendored uboot then in nixpkgs based on k900's feedback. 

Ultimately, I'm fine waiting another uboot release and checking how things are again and just keeping asahi-uboot out of nixpkgs for the time being.

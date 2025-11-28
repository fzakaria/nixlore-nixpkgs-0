From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: pkcs11 key enumeration fails with "pin required"
Date: Fri, 28 Nov 2025 21:01:12 +0000
Message-ID: <466049.c3590451236@nixpkgs.nixlore.dev>
In-Reply-To: <466049@nixpkgs.nixlore.dev>
References: <466049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466049#issuecomment-3590451236
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erdnaxe just to confirm, which version of OpenSSH are you running? (`ssh -V`)? 

Edit: The patches all apply cleanly, apparently they didn't cherry-pick them for 10.2p1. They'll likely be in 10.3.

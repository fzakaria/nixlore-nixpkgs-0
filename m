From: "maartenvanschagen" <maartenvanschagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security: assertion 'security parameter in boot.kernelParams cannot be used when security.lsm is used' always fires
Date: Sun, 19 Apr 2026 15:12:28 +0000
Message-ID: <510901.c4276190618@nixpkgs.nixlore.dev>
In-Reply-To: <510901@nixpkgs.nixlore.dev>
References: <510901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510901#issuecomment-4276190618
X-GitHub-Login: maartenvanschagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi eclairevoyant,
`security.lsm = lib.mkForce [ ];` does seem to work!
I assume that this is not the intended method though.
Thank you!

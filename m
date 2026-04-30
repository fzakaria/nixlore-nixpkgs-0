From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/parallels-guest: fix prltoolsd on NixOS for Parallels 26+
Date: Thu, 30 Apr 2026 12:34:38 +0000
Message-ID: <513034.r4205123663@nixpkgs.nixlore.dev>
In-Reply-To: <513034@nixpkgs.nixlore.dev>
References: <513034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513034#pullrequestreview-4205123663
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am able to confirm the behavior of mounting at `/mnt/psf` with a Fedora parallels VM and the folder perm 0755 is aligned with the official behavior. Also tested on a freshly created NixOS VM that this change works. Approving and thanks for your awesome work.

Reviewed-by: codgician <codgician@users.noreply.github.com>

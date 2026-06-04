From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/networking/wpa_supplicant.nix: failed chown due to Read-only file system
Date: Thu, 04 Jun 2026 19:18:14 +0000
Message-ID: <526488.c4625354383@nixpkgs.nixlore.dev>
In-Reply-To: <526488@nixpkgs.nixlore.dev>
References: <526488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526488#issuecomment-4625354383
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for looking into it.  
I expect non-recursive chown should work until moment someone specify `imperative.conf` in extra configs.  
Probably can move imperative config to `/var/lib` or `/var/db`  which I have weird feeling that I should not modify freely myself and should not place my stuff in.  
And in any case it might be more reliably to just add an assertion about non-overlapping paths.

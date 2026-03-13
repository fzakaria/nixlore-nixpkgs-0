From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: Build failure: telegram-desktop (zip.h: No such file or directory)
Date: Fri, 13 Mar 2026 17:00:10 +0000
Message-ID: <497549.c4056585337@nixpkgs.nixlore.dev>
In-Reply-To: <497549@nixpkgs.nixlore.dev>
References: <497549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497549#issuecomment-4056585337
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hello, Is this related?

@cesargomez89 logs that you provided only show warnings, error why build failed in likely further up in logs (the error coming frońm nix shows only last 25 lines of the build lox)

> When I build locally it still doesn't work. Do I have to wait for some MR to be merged or sth?

@MaxMatti  while telegram-desktop with the fix is already cached, the `nixos-25.11` channel didn't get a bump to a version that has the fix yet, as not all automatic tests have been ran

you can track pr progress here: https://nixpk.gs/pr-tracker.html?pr=499107
you can fetch the cached build using `nix-store --realise /nix/store/lk77vznim1zzqldb1vphrpv7apyv4z8n-telegram-desktop-6.4.1` (the store path comes from the details page of the hydra build)

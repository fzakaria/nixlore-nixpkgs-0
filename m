From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security.pam.services: fprintd fingerprint authentication fails after suspend/resume due to stale PAM sessions in screen locker
Date: Wed, 20 May 2026 17:24:46 +0000
Message-ID: <432276.c4500871418@nixpkgs.nixlore.dev>
In-Reply-To: <432276@nixpkgs.nixlore.dev>
References: <432276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432276#issuecomment-4500871418
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last year I quickly forked and fixed it. I am using this for several months without issues but upstream might have drifted and was not able to upstream. Freedesktop gitlab has restrictions on PRs. 

https://codeberg.org/wvhulle/libfprint

Obviously this was mostly vibe coded but I also spend several at days of semi serious debugging. Feel free to steal the patch

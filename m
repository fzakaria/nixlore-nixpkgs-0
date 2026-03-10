From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: Build failure: telegram-desktop (zip.h: No such file or directory)
Date: Tue, 10 Mar 2026 06:45:13 +0000
Message-ID: <497549.c4029084574@nixpkgs.nixlore.dev>
In-Reply-To: <497549@nixpkgs.nixlore.dev>
References: <497549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497549#issuecomment-4029084574
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The regression is also on current `staging-next` which will reach unstable+master with PR #497493 but in that branch there's a workaround (972f98b1b374b41b3bde77cae0db073627e02ce9).  For 25.11 noone's committed yet, as far as I know.  I'd say that ideally "you" should agree on the same fix for both.

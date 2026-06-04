From: "0xSA7" <0xSA7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coulomb: fix wrapper injection and missing GUI icons
Date: Thu, 04 Jun 2026 04:28:08 +0000
Message-ID: <526664.c4618947779@nixpkgs.nixlore.dev>
In-Reply-To: <526664@nixpkgs.nixlore.dev>
References: <526664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526664#issuecomment-4618947779
X-GitHub-Login: 0xSA7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Aleksanaa @thtrf @drupol , 

I've force-pushed the clean commit fixing the Coulomb icons issue (moving `makeWrapper` to `postFixup` and adding the missing SVG dependencies). 

The previous CI runs were cancelled during the force-push, leaving the checks in a failed/cancelled state. Could one of you please hit the **'Approve and run'** button so the CI can re-evaluate the new commit? Thanks!

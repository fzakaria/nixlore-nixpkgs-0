From: "sevanspowell" <sevanspowell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: Link with libxml2_13
Date: Wed, 31 Dec 2025 02:05:16 +0000
Message-ID: <475147.c3701220071@nixpkgs.nixlore.dev>
In-Reply-To: <475147@nixpkgs.nixlore.dev>
References: <475147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475147#issuecomment-3701220071
X-GitHub-Login: sevanspowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this!

I was using the  Canon UFR2 driver in nixos-25.05 without issue. After upgrading to nixos-25.11 it failed with: https://github.com/nixos/nixpkgs/issues/440634.

I tested this on a Canon iR-ADV C3826 using nixos-25.11 (x86_64-linux) and it now works again.

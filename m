From: "samunemeth" <samunemeth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lightdm: `users.conf` is created by module but not used
Date: Fri, 18 Sep 2026 10:54:40 +0000
Message-ID: <564091.c5728987312@nixpkgs.nixlore.dev>
In-Reply-To: <564091@nixpkgs.nixlore.dev>
References: <564091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564091#issuecomment-5728987312
X-GitHub-Login: samunemeth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I recommend that you open a pull request for this. If you are correct that this file is redundant, it should not be too hard to remove it. I just fixed a small unrelated input validation issue last time, so I am probably not the correct person to help with this.

The bigger issue here seems to be that there are no maintainers marked. I only found @aszlig in the maintainers list for the test.

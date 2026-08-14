From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nanoemoji: incorrect hash
Date: Fri, 14 Aug 2026 21:48:15 +0000
Message-ID: <552793.c5298499974@nixpkgs.nixlore.dev>
In-Reply-To: <552793@nixpkgs.nixlore.dev>
References: <552793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552793#issuecomment-5298499974
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just re-tested locally and can confirm this is already resolved by #552075 on master.
The correct hash you mention is present [here](https://github.com/NixOS/nixpkgs/blob/1e544d5f3944e555dd7919258882562e616407a8/pkgs/development/python-modules/nanoemoji/default.nix#L33-L33).

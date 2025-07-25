From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openldap (i686-pc-linux-gnu)
Date: Fri, 25 Jul 2025 22:45:19 +0000
Message-ID: <426717.c3120592896@nixpkgs.nixlore.dev>
In-Reply-To: <426717@nixpkgs.nixlore.dev>
References: <426717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426717#issuecomment-3120592896
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Some lutris are built on Hydra, but they fail on a different dependency:

I did initially see those when setting `doCheck = false;` on openldap, but they seem to be fixed in the current state of #425387 . As such I got lutris to build again with #410053 applied and `doCheck = !stdenv.hostPlatform.isi686;` in openldap.

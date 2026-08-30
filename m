From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: lack of redis module in nextcloud-occ
Date: Sun, 30 Aug 2026 17:24:53 +0000
Message-ID: <558003.c5470172527@nixpkgs.nixlore.dev>
In-Reply-To: <558003@nixpkgs.nixlore.dev>
References: <558003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558003#issuecomment-5470172527
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course it would be amazing to fix it upstream if it's broken but meanwhile we do not have working exapps in nixos.

I'm sorry, but I don't follow.

Anyways, if we start throwing PHP binaries of PHP services into systemPackages, we'll start breaking everyone who has >1 of these services on a NixOS system (yes, it might be debatable if you _want_ it, but it's a needless breakage nonetheless).

I guess what we should do is append `${phpPackage}/bin` to the PATH of nextcloud-occ itself?

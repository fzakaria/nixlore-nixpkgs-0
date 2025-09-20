From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinycc, cdimgtools, docutils and other packages using fetchFromRepoOrCz cannot download sources from the UK
Date: Sat, 20 Sep 2025 14:37:14 +0000
Message-ID: <444342.c3315008180@nixpkgs.nixlore.dev>
In-Reply-To: <444342@nixpkgs.nixlore.dev>
References: <444342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444342#issuecomment-3315008180
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are there reliable mirrors of repo.or.cz that don't have that issue?
> 
> if not, i don't think this is an issue we can really address. they're deliberately not serving to UK IPs to avoid being fined. for now just use a proxy/VPN i guess.

The best option may be using `fetchurl` with an archive.org url, but not sure how good of an idea it is. It's the best one I've got, though.

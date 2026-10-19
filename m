From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.14.1 -> 3.15.1
Date: Mon, 19 Oct 2026 07:14:41 +0000
Message-ID: <572832.c6261807364@nixpkgs.nixlore.dev>
In-Reply-To: <572832@nixpkgs.nixlore.dev>
References: <572832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572832#issuecomment-6261807364
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, all the packages I've checked are failing because of other packages. For instance, python-sphinx and openssl are not building currently on staging. What should we do? Wait for a fix? Or merge now and see later?

I would merge this PR if I would know that it is not breaking anything. But how to check this ? Rebuild current unstable with this PR ?

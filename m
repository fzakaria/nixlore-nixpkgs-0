From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: add license information
Date: Mon, 05 Oct 2026 20:29:14 +0000
Message-ID: <540767.c6002352151@nixpkgs.nixlore.dev>
In-Reply-To: <540767@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767#issuecomment-6002352151
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you're right, there are only a handful of Bioc packages with license_is_FOSS or license_restricts_use fields. we can override those by hand accordingly. 

About the `+ file LICENSE` mess: if we go for anything with a `+ file LICENSE` is unfree, then we have some maintenance burden on our hand. We can't just leave it like that, because [see above](https://github.com/NixOS/nixpkgs/pull/540767#pullrequestreview-4688908121). So we need that override solution. Here it is: https://github.com/Kupac/nixpkgs/commit/0a9eb9954efe5cc9d5226e4fa0f16b5a15544c7b

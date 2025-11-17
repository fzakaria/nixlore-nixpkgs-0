From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-go: enable static build via CGO_ENABLED=0
Date: Mon, 17 Nov 2025 10:11:16 +0000
Message-ID: <440958.c3540944019@nixpkgs.nixlore.dev>
In-Reply-To: <440958@nixpkgs.nixlore.dev>
References: <440958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440958#issuecomment-3540944019
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin Indeed. But what would be the proper fix, given that the original build (outside pkgsStatic) works just fine? Adjusting the generic mechanism behind "pkgs.pkgsStatic"? Set "doCheck" depending on "isStatic"? Shuffling dependencies around between host/build/target? ...

From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ksh has been archived
Date: Mon, 20 Oct 2025 17:10:50 +0000
Message-ID: <453415.c3423011615@nixpkgs.nixlore.dev>
In-Reply-To: <453415@nixpkgs.nixlore.dev>
References: <453415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453415#issuecomment-3423011615
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My plan:
- Fix `openssl` on darwin (if enabled sandbox) https://github.com/NixOS/nixpkgs/pull/453695
- Remove `ksh` from darwin stdenv https://github.com/NixOS/nixpkgs/pull/453514
- Add `ksh93` https://github.com/NixOS/nixpkgs/pull/453889
- Phase out uses of `ksh` by
	- migrating to use `ksh93`; or
	- removing as in https://github.com/NixOS/nixpkgs/pull/453420

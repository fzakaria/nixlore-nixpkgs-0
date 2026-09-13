From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.libcap_ng
Date: Sun, 13 Sep 2026 07:49:46 +0000
Message-ID: <562705.c5652046202@nixpkgs.nixlore.dev>
In-Reply-To: <562705@nixpkgs.nixlore.dev>
References: <562705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562705#issuecomment-5652046202
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting and bisecting. Opened https://github.com/stevegrubb/libcap-ng/issues/85 upstream, opened https://github.com/NixOS/nixpkgs/pull/562812 in nixpkgs as an interim fix if you want to test that.

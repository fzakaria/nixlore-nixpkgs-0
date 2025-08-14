From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junixsocket{,-native}-common: init at 2.10.1
Date: Thu, 14 Aug 2025 22:19:19 +0000
Message-ID: <427538.c3190021130@nixpkgs.nixlore.dev>
In-Reply-To: <427538@nixpkgs.nixlore.dev>
References: <427538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427538#issuecomment-3190021130
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > for some reason the meta attributes are not passed to the final derivation
> 
> Is this because `fetchMavenArtifact` is top-level and not wrapped in `stdenv.mkDerivation`?

Yeah, but I expected `fetchMavenArtifact`  to do it.

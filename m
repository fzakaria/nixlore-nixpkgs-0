From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildstream-plugins: 2.4.0 -> 2.5.0
Date: Sun, 24 Aug 2025 21:52:04 +0000
Message-ID: <436489.c3218399785@nixpkgs.nixlore.dev>
In-Reply-To: <436489@nixpkgs.nixlore.dev>
References: <436489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436489#issuecomment-3218399785
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why Buildstream fails to build is due to https://github.com/Ezibenroc/PyRoaringBitMap/issues/134 - a new release of this package and Buildstream that uses the new version, will need to be made before this PR can be merged.

From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchFromTangled: init
Date: Tue, 18 Aug 2026 13:22:22 +0000
Message-ID: <551110.r4961361452@nixpkgs.nixlore.dev>
In-Reply-To: <551110@nixpkgs.nixlore.dev>
References: <551110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551110#pullrequestreview-4961361452
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff w.r.t. `fetchgithub/default.nix`:
```shell
delta \
	<(curl https://raw.githubusercontent.com/isabelroses/nixpkgs/fetchtangled/pkgs/build-support/fetchgithub/default.nix) \
	<(curl https://raw.githubusercontent.com/isabelroses/nixpkgs/fetchtangled/pkgs/build-support/fetchtangled/default.nix)
```
diff result: https://gist.github.com/pbsds/8d895bdb7ae006603565447e32fafe16

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uradvd: wrong pname is exported in packages.json.br
Date: Mon, 06 Oct 2025 04:15:11 +0000
Message-ID: <446641.c3369860702@nixpkgs.nixlore.dev>
In-Reply-To: <446641@nixpkgs.nixlore.dev>
References: <446641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446641#issuecomment-3369860702
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's probably just the letter at the beginning of the version that is confusing nix, because nix doesn't know what a `pname` or `version` is (that's an abstraction that's specific to `stdenv.mkDerivation`.)

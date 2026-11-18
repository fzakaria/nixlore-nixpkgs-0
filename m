From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: set soname to libsqlite3.so.0
Date: Wed, 18 Nov 2026 20:57:10 +0000
Message-ID: <573565.c6991419956@nixpkgs.nixlore.dev>
In-Reply-To: <573565@nixpkgs.nixlore.dev>
References: <573565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573565#issuecomment-6991419956
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also want this. It's more consistent with other OSes and makes the dynamic loader more accurate. Not having a soname can bite in bizarre edge cases even in Nix (particularly when dealing with software than vendors some of its libraries).

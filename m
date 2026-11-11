From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.stable: nix_2_34 -> nix_2_35
Date: Wed, 11 Nov 2026 21:38:39 +0000
Message-ID: <586188.c6807648409@nixpkgs.nixlore.dev>
In-Reply-To: <586188@nixpkgs.nixlore.dev>
References: <586188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586188#issuecomment-6807648409
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `nix-serve`. As nix-serve is not really maintained anymore, I think we should drop it or someone starts to maintain it.


https://github.com/aristanetworks/nix-serve-ng might be an option to consider instead of dropping (it's already packaged in an outdated version, but not available top-level as far as I can tell)

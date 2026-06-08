From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Mon, 08 Jun 2026 20:35:14 +0000
Message-ID: <509610.c4653291973@nixpkgs.nixlore.dev>
In-Reply-To: <509610@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#issuecomment-4653291973
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, go ahead! Be sure to only reuse types tho, as the rest is fairly messy (because I did not care for my personal config :sweat_smile:). You should probably use `freeformType = lib.types.attrs` in most submodule types here, but again, I did not care for my own config :p

From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lektor: 3.4.0b12 -> 3.4.0b14
Date: Wed, 13 May 2026 17:21:28 +0000
Message-ID: <519830.c4443585271@nixpkgs.nixlore.dev>
In-Reply-To: <519830@nixpkgs.nixlore.dev>
References: <519830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519830#issuecomment-4443585271
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that fs watch fails on darwin when sandbox is enabled
https://github.com/NixOS/nixpkgs/blob/1bb8da4fc976f1c62ac10df2053e4210d0a3c7fc/pkgs/development/web/nodejs/nodejs.nix#L445-L446

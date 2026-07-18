From: "inschrift-spruch-raum" <inschrift-spruch-raum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa:Provide NixOS-WSL support for mesa.
Date: Sat, 18 Jul 2026 07:05:55 +0000
Message-ID: <543110.c5010342429@nixpkgs.nixlore.dev>
In-Reply-To: <543110@nixpkgs.nixlore.dev>
References: <543110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543110#issuecomment-5010342429
X-GitHub-Login: inschrift-spruch-raum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linking proprietary WSLlib via ld is indeed unlikely, but could we include extraPackages in RUNPATH and provide a control option?

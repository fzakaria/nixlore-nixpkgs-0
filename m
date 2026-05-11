From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraftServers: move to by-name
Date: Mon, 11 May 2026 21:10:43 +0000
Message-ID: <512168.c4425226328@nixpkgs.nixlore.dev>
In-Reply-To: <512168@nixpkgs.nixlore.dev>
References: <512168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512168#issuecomment-4425226328
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think nixpkgs-vet is wrong here. `recurseForDerivations` works fine with pkgs/by-name.

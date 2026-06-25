From: "metakunt" <metakunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Thu, 25 Jun 2026 21:11:13 +0000
Message-ID: <532842.c4804190858@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#issuecomment-4804190858
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible that you split this up? Not sure how the nix development process works, but the artefacts loreserver, lore and liblore.so could be separate outputs, couldn't they?

For example you can very well run the lore client locally without a lore server present. Similarly you can have the lore server without a client.

For C development liblore.so seems enough, the rust binaries don't depend on it anyways.

From: "PadowYT2" <PadowYT2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Thu, 13 Nov 2025 20:31:43 +0000
Message-ID: <456521.r3461572115@nixpkgs.nixlore.dev>
In-Reply-To: <456521@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#pullrequestreview-3461572115
X-GitHub-Login: PadowYT2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently to create a user (which is what you want on a first install), you need to run `php artisan p:user:make` but that is `/nix/store/...-php /nix/store/...-pterodactyl-panel p:user:make` which would be troubling if you haven't read Pterodactyl's documentation. I'm not sure what could be done about this though? Sonmething like `pterodactyl-cli p:user:make`?

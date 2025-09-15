From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/windmill: Fix database setup config + target unit
Date: Mon, 15 Sep 2025 10:10:00 +0000
Message-ID: <442367.c3291405074@nixpkgs.nixlore.dev>
In-Reply-To: <442367@nixpkgs.nixlore.dev>
References: <442367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442367#issuecomment-3291405074
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the requires relationship conditional to be compatible with custom configurations. Systemd errors when related units are missing (as it should, since the relationship is _requires_), instead of ignoring.

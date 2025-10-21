From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: upgrade default from 10.11 to 11.4
Date: Tue, 21 Oct 2025 08:59:50 +0000
Message-ID: <452844.c3425510646@nixpkgs.nixlore.dev>
In-Reply-To: <452844@nixpkgs.nixlore.dev>
References: <452844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452844#issuecomment-3425510646
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-darwin case [did not build](https://hydra.nixos.org/job/nixpkgs/trunk/mariadb_114.x86_64-darwin) (not a very new thing, many retries).  And as `mariadb` is a blocker for `nixpkgs-ustable`, this is now blocking the channel.

From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: use sha256 instead of sha256_generic
Date: Tue, 23 Sep 2025 22:53:22 +0000
Message-ID: <434430.c3325803687@nixpkgs.nixlore.dev>
In-Reply-To: <434430@nixpkgs.nixlore.dev>
References: <434430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434430#issuecomment-3325803687
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this should be backported to stable, otherwise this will break for more people once 6.17 lands in latest (currently only breaks NixOS stable with linux testing)

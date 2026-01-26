From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.btf: init
Date: Mon, 26 Jan 2026 16:55:18 +0000
Message-ID: <484057.c3800627383@nixpkgs.nixlore.dev>
In-Reply-To: <484057@nixpkgs.nixlore.dev>
References: <484057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484057#issuecomment-3800627383
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose the question is whether we want to merge that PR before we find a better solution by modifying systemd.

I am working on allocating users for nix builds with nsresourced, and not having nsresourced working in nixpkgs would make the change substantially less useful.

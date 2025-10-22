From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich-kiosk: init module
Date: Wed, 22 Oct 2025 17:16:28 +0000
Message-ID: <451977.c3433395303@nixpkgs.nixlore.dev>
In-Reply-To: <451977@nixpkgs.nixlore.dev>
References: <451977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451977#issuecomment-3433395303
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It'll get added to the `system.slice` automatically. Or did you mean another one in particular?
> 
> Iirc there's one for immich.

Ah yeah, thanks. Thinking about it though, immich-kiosk could potentially be used with a remote immich instance (and the immich-server dependency is already optional), so its probably best to keep it separate.

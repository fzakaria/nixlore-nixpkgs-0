From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Set services.nextcloud.poolSettings."pm.status_path" by default
Date: Tue, 11 Nov 2025 20:56:22 +0000
Message-ID: <460647.r3450078812@nixpkgs.nixlore.dev>
In-Reply-To: <460647@nixpkgs.nixlore.dev>
References: <460647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460647#pullrequestreview-3450078812
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Considering that phpfpm is only exposed via uds, I don't see any issue enabling this by default.

cc @nixos/php this is the second PHP-backed module doing that. I kinda wonder why this is not the default?

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>

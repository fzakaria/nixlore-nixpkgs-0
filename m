From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "workflows/eval: disable swap"
Date: Sat, 09 Aug 2025 15:38:49 +0000
Message-ID: <432286.r3103108660@nixpkgs.nixlore.dev>
In-Reply-To: <432286@nixpkgs.nixlore.dev>
References: <432286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432286#pullrequestreview-3103108660
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There are likely tricks that we can run with systemd’s and Linux’s OOM knobs and adjustments, but the immediate restoration of swap combined with data-derived timeouts is where the smart money lands.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>

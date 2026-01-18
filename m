From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Sun, 18 Jan 2026 22:15:43 +0000
Message-ID: <475273.r3675801297@nixpkgs.nixlore.dev>
In-Reply-To: <475273@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#pullrequestreview-3675801297
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that you should not split this in a `linux` and `darwin` items.
You could have a single derivation with some attributes that are conditional.

If you keep it this way, then move the common items in a `let in` block.

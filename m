From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update: fix changelog
Date: Mon, 27 Apr 2026 19:13:26 +0000
Message-ID: <514141.c4329755466@nixpkgs.nixlore.dev>
In-Reply-To: <514141@nixpkgs.nixlore.dev>
References: <514141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514141#issuecomment-4329755466
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `src.tag` in `meta` can break if overriding the package (see #367739).

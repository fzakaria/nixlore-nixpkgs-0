From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Sun, 08 Nov 2026 04:52:45 +0000
Message-ID: <553381.c6717437777@nixpkgs.nixlore.dev>
In-Reply-To: <553381@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#issuecomment-6717437777
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing, @tebriel . I tested with `nix-build -A kirocrew`, and that continues to work. When I rebase on latest master, GeoPandas breaks.

This is the issue for it: https://github.com/NixOS/nixpkgs/issues/584540
A fix was merged into staging, not yet in master. So I expect this package to resume working shortly.

Do you have any other concerns I can address, meanwhile?

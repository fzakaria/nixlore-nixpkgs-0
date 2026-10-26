From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ccache: 4.14.1 -> 4.14.2
Date: Mon, 26 Oct 2026 19:54:24 +0000
Message-ID: <576177.c6425877391@nixpkgs.nixlore.dev>
In-Reply-To: <576177@nixpkgs.nixlore.dev>
References: <576177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576177#issuecomment-6425877391
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I can test on darwin. I think we can fix this with an availableOn check like some other packages do: https://github.com/NixOS/nixpkgs/blob/0a3568c863420a23cb6b8816a0282ba96333b714/pkgs/by-name/nv/nvc/package.nix#L42

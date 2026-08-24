From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qaul, qauld: init at 2.0.0-rc.6
Date: Mon, 24 Aug 2026 04:04:15 +0000
Message-ID: <549249.rc3840625201@nixpkgs.nixlore.dev>
In-Reply-To: <549249.rc3836017595@nixpkgs.nixlore.dev>
References: <549249@nixpkgs.nixlore.dev> <549249.rc3836017595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249#discussion_r3840625201
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qa/qauld/package.nix b/pkgs/by-name/qa/qauld/package.nix

I understand, but is there some `path/to/library/liblibqual${libExt}` that we can use instead of a find call? That seems like something where there'd be a deterministic place that compilation will leave it.

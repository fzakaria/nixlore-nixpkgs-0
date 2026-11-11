From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ca: set {NIX_,}SSL_CERT_FILE
Date: Wed, 11 Nov 2026 13:52:19 +0000
Message-ID: <578494.r5859784801@nixpkgs.nixlore.dev>
In-Reply-To: <578494@nixpkgs.nixlore.dev>
References: <578494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578494#pullrequestreview-5859784801
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you explain a bit more why we shouldn't instead patch each app to query the more standard `SSL_CERT_FILE` environment variable? Ie. why does this need to be nix-specific.

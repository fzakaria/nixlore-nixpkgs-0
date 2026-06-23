From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pkgs-lib/formats: Use .attrs.json directly for TOML"
Date: Tue, 23 Jun 2026 14:56:05 +0000
Message-ID: <530338.c4780497323@nixpkgs.nixlore.dev>
In-Reply-To: <530338@nixpkgs.nixlore.dev>
References: <530338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530338#issuecomment-4780497323
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this revert was made in haste, we can't serialise null to TOML anyway. See https://github.com/NixOS/nixpkgs/pull/534615 for reapply.

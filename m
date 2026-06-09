From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: Use .attrs.json where possible
Date: Tue, 09 Jun 2026 21:36:47 +0000
Message-ID: <524404.c4664292483@nixpkgs.nixlore.dev>
In-Reply-To: <524404@nixpkgs.nixlore.dev>
References: <524404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524404#issuecomment-4664292483
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, here's how: `nix-build --expr 'let pkgs = import ./. {}; in (pkgs.formats.yaml {}).generate "oops.yaml" null'`

This should definitely at least be an assertion.

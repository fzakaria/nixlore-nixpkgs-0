From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/packages-info: add pname fallback
Date: Thu, 15 Jan 2026 10:25:46 +0000
Message-ID: <480323.c3754046489@nixpkgs.nixlore.dev>
In-Reply-To: <480323@nixpkgs.nixlore.dev>
References: <480323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480323#issuecomment-3754046489
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can probably refactor things, but I believe `meta` is always set by `mkDerivation` anyway and `name` is required by `builtins.derivation`, so these should always be available anyway.

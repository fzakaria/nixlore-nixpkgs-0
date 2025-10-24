From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/stage: assert no by-name overwrites
Date: Fri, 24 Oct 2025 10:25:17 +0000
Message-ID: <454525.c3442392702@nixpkgs.nixlore.dev>
In-Reply-To: <454525@nixpkgs.nixlore.dev>
References: <454525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454525#issuecomment-3442392702
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really need to print the line number at all? It should be trivial to look for `foo = ` in all-packages.nix.

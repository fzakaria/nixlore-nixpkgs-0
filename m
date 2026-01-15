From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/packages-info: add pname fallback
Date: Thu, 15 Jan 2026 10:31:42 +0000
Message-ID: <480323.c3754071346@nixpkgs.nixlore.dev>
In-Reply-To: <480323@nixpkgs.nixlore.dev>
References: <480323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480323#issuecomment-3754071346
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the same is true for `system`, it is required by builtins derivation. `outputName` seems to be set on a derivation by default, too - so we can also inherit that unconditionally.

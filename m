From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/javascript: clarify `pnpm.override` x cross-compilation
Date: Sat, 20 Dec 2025 06:00:08 +0000
Message-ID: <472622.c3677433517@nixpkgs.nixlore.dev>
In-Reply-To: <472622@nixpkgs.nixlore.dev>
References: <472622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472622#issuecomment-3677433517
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the case of `signal-desktop`, which uses pnpm_10 and nodejs_22, both of the following work:
- `pnpm_10.override { nodejs = buildPackages.nodejs_22; }`
- `pnpm_10.override { nodejs = buildPackages.nodejs_25; }`

i.e., do we actually need to `override` at all? or is it actually fine for `pnpm` to use a different nodejs than the nodejs given to `nativeBuildInputs`?

From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Sat, 20 Dec 2025 10:26:52 +0000
Message-ID: <469437.c3677701171@nixpkgs.nixlore.dev>
In-Reply-To: <469437@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#issuecomment-3677701171
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the breakage, I was confident we handled it [here](https://github.com/NixOS/nixpkgs/blob/9f2af536830b62288e3babfecbf5084f9e81c08e/pkgs/development/tools/pnpm/generic.nix#L74-L87) but now I see this breaks `pnpm_9.fetchDeps`, investigating.

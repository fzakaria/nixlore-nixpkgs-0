From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: set pname and version
Date: Thu, 02 Oct 2025 18:33:23 +0000
Message-ID: <448051.c3362482573@nixpkgs.nixlore.dev>
In-Reply-To: <448051@nixpkgs.nixlore.dev>
References: <448051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448051#issuecomment-3362482573
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> symlinkJoin doesn't take pname or version. See https://github.com/NixOS/nixpkgs/blob/adc400d9d439960adf72d9a0c3991044945ac331/pkgs/build-support/trivial-builders/default.nix#L576

@scrumplex If you look closer at the line you highlighted, just below it, it can infer `name` from `pname` and `version`, then `_args` is passed to the `mkDerivation` with the specified `pname` and `version`.

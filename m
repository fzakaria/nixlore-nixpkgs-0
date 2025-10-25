From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos-rebuild-ng: support using nix-output-monitor
Date: Sat, 25 Oct 2025 15:07:29 +0000
Message-ID: <455383.rc2462900869@nixpkgs.nixlore.dev>
In-Reply-To: <455383.rc2462193592@nixpkgs.nixlore.dev>
References: <455383@nixpkgs.nixlore.dev> <455383.rc2462193592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455383#discussion_r2462900869
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-output-monitor/package.nix b/pkgs/by-name/ni/nix-output-monitor/package.nix

But do we really need those patches? When we wrap the Python programs we add everything from `nativeBuildInputs` to the PATH. So I assume just adding `nix-output-monitor` to `nixos-rebuild-ng` derivation should be sufficient here.

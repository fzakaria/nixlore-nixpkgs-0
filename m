From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] portable generation of configuration files
Date: Thu, 12 Nov 2026 13:26:33 +0000
Message-ID: <577887.rc4551025666@nixpkgs.nixlore.dev>
In-Reply-To: <577887.patch.28c49e673143@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev> <577887.patch.28c49e673143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887#discussion_r4551025666
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/generated-files.nix b/pkgs/pkgs-lib/generated-files.nix

maybe rather than directly writing to derivations, it would be nice if we would at least be compatible with a future scenario where we might have a nix-native way of producing a string version of the config files in their respective formats (`builtins.toYAML` or whatever)

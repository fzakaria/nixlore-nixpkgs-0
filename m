From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harper{,-desktop}; vscode-extensions.elijah-potter.harper: 2.7.0 -> 2.8.0
Date: Thu, 13 Aug 2026 21:38:56 +0000
Message-ID: <552390.rc3779297665@nixpkgs.nixlore.dev>
In-Reply-To: <552390.patch.ec806649b15d@nixpkgs.nixlore.dev>
References: <552390@nixpkgs.nixlore.dev> <552390.patch.ec806649b15d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552390#discussion_r3779297665
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harper/package.nix b/pkgs/by-name/ha/harper/package.nix

This might reduce toil, making the update script also update the vscode extension hash
```nix
tests.vscode = vscode-extensions.elijah-potter.harper;
updateScript = nix-update-script { extraArgs = [ "--subpackage" "tests.vscode" ];  };
```

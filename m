From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: Some completions are broken since 4.2.0
Date: Wed, 26 Nov 2025 13:35:00 +0000
Message-ID: <462025.c3581353705@nixpkgs.nixlore.dev>
In-Reply-To: <462025@nixpkgs.nixlore.dev>
References: <462025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462025#issuecomment-3581353705
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>     programs.fish.interactiveShellInit = ''
>       set -p fish_complete_path ${config.programs.fish.package}/share/fish/completions
>     '';
> ```

That workaround had the side effect for me that autocompletion for "just" recipes with arguments were broken in graphical terminals like konsole or ghostty. It does work when logging in per ssh to the same host.

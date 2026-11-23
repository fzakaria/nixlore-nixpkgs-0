From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add bin/prismlauncher on darwin and only wrap the launcher
Date: Mon, 23 Nov 2026 13:55:58 +0000
Message-ID: <591731.r6022897729@nixpkgs.nixlore.dev>
In-Reply-To: <591731@nixpkgs.nixlore.dev>
References: <591731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591731#pullrequestreview-6022897729
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built on `aarch64-darwin` successfully.
Ran:

```
prismlauncher --version
prismlauncher &                         # the window opened

# Launching the app bundle also works:
open "$(dirname $(readlink -f $(which prismlauncher)))/../.."
```

On master, running this yields:
`error: unable to execute '/nix/store/rmg9r9j1ff2kbyxyb30aagbx2qdkvf3a-prismlauncher-11.1.1/bin/prismlauncher': No such file or directory`

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>

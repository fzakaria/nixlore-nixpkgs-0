From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: init at 0.4.1
Date: Sun, 15 Mar 2026 19:45:57 +0000
Message-ID: <500184.c4063758234@nixpkgs.nixlore.dev>
In-Reply-To: <500184@nixpkgs.nixlore.dev>
References: <500184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500184#issuecomment-4063758234
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tazjin said on IRC this may be blocked on libxkbcommon currently in staging-next

Thanks for the review!

Is this why I'm getting
```
structuredAttrs is enabled
exporting https://codeberg.org/ifreund/zig-xkbcommon?ref=main (rev a10651157cb1545ee3ae3818b4c7437c64d16462) into /nix/store/dq3dwn2bvcpqnmjdpblk9ki3cll0p7bq-zig-xkbcommon?ref=main-a106511
Initialized empty Git repository in /nix/store/dq3dwn2bvcpqnmjdpblk9ki3cll0p7bq-zig-xkbcommon?ref=main-a106511/.git/
fatal: https://codeberg.org/ifreund/zig-xkbcommon?ref=main/info/refs not valid: could not determine hash algorithm; is this a git repository?
fatal: https://codeberg.org/ifreund/zig-xkbcommon?ref=main/info/refs not valid: could not determine hash algorithm; is this a git repository?
ERROR: `git fetch' failed.
This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags' and without `--depth=1'...
fatal: https://codeberg.org/ifreund/zig-xkbcommon?ref=main/info/refs not valid: could not determine hash algorithm; is this a git repository?
Unable to checkout a10651157cb1545ee3ae3818b4c7437c64d16462 from https://codeberg.org/ifreund/zig-xkbcommon?ref=main.
```

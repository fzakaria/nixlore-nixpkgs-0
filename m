From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: use Lua 5.5 for mod_magnet
Date: Mon, 05 Oct 2026 15:21:23 +0000
Message-ID: <570531.c5997482096@nixpkgs.nixlore.dev>
In-Reply-To: <570531@nixpkgs.nixlore.dev>
References: <570531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570531#issuecomment-5997482096
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570531 --extra-nixpkgs-config '{ packageOverrides = pkgs: { lighttpd = pkgs.lighttpd.override { enableMagnet = true; }; }; }' --package lighttpd`
Commit: `0fc74314bcae16c9ef51eeaad4ee500d03964562`

---
### `x86_64-linux`

  ✅ 1 package built:

- lighttpd

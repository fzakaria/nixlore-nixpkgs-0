From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Mon, 02 Mar 2026 19:00:49 +0000
Message-ID: <493089.rc2874138231@nixpkgs.nixlore.dev>
In-Reply-To: <493089.patch.146fb01d7d77@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.patch.146fb01d7d77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r2874138231
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/synchronicity/default.nix b/pkgs/development/python-modules/synchronicity/default.nix

```suggestion
    tag = "v${finalAttrs.version}";
```

From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter-textobjects: loop or previous error loading module 'nvim-treesitter-textobjects'
Date: Tue, 06 Jan 2026 12:54:37 +0000
Message-ID: <477425.c3714598635@nixpkgs.nixlore.dev>
In-Reply-To: <477425@nixpkgs.nixlore.dev>
References: <477425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477425#issuecomment-3714598635
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the upstream README:

> [!CAUTION]
> The `master` branch is frozen and provided for backward compatibility only. All future updates happen on the [`main` branch](https://github.com/nvim-treesitter/nvim-treesitter-textobjects/tree/main), which will become the default branch in the future.

---

The package should be switched to the `main` branch which has [the mentioned commit](https://github.com/nvim-treesitter/nvim-treesitter-textobjects/commit/28a3494c075ef0f353314f627546537e43c09592).

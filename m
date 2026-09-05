From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oklch-color-picker: add X11 runtime dependencies
Date: Sat, 05 Sep 2026 23:15:56 +0000
Message-ID: <560343.r5123356770@nixpkgs.nixlore.dev>
In-Reply-To: <560343@nixpkgs.nixlore.dev>
References: <560343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560343#pullrequestreview-5123356770
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there, thanks for the change! And the great project.

Package builds and works on my Linux, x86_64.

I personally use this nvim config option which works nicely for me:
```lua
  {
    "eero-lehtinen/oklch-color-picker.nvim",
    event = "VeryLazy",
    version = "*",
    keys = {
      {
        "<leader>v",
        function() require("oklch-color-picker").pick_under_cursor() end,
        desc = "Color pick under cursor",
      },
    },
    ---@type oklch.Opts
    opts = {
      auto_download = false,
    },
  },
```
(neovim, lazy.nvim)

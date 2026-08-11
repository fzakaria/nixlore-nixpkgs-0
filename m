From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blink-pairs 0.5.0 -> 0.6.0
Date: Tue, 11 Aug 2026 10:44:27 +0000
Message-ID: <544711.c5252114513@nixpkgs.nixlore.dev>
In-Reply-To: <544711@nixpkgs.nixlore.dev>
References: <544711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544711#issuecomment-5252114513
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It didn't load correctly:
> 
> ```
> blink.pairs  v0.6+ uses a new build/download system for the native library. Please add  build = function() require('blink.pairs').build():pwait(60000) end  OR  build = function()
>  require('blink.pairs').download():pwait(60000) end  to your lazy.nvim config. For vim.pack, simply call either function before calling setup().
> ```

Are you loading this plugin through nixvim with `performance.combinePlugins.enable = true`? If so, that should be what's causing the issue

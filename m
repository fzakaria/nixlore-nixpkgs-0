From: "christoph-blessing" <christoph-blessing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.nvim-treesitter.withAllGrammars: "module nvim-treesitter.configs not found"
Date: Mon, 05 Jan 2026 09:57:26 +0000
Message-ID: <477072.c3709730321@nixpkgs.nixlore.dev>
In-Reply-To: <477072@nixpkgs.nixlore.dev>
References: <477072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477072#issuecomment-3709730321
X-GitHub-Login: christoph-blessing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same error but I fixed it by removing the following line from my Lazy configuration for `nvim-treesitter`:

```
main = "nvim-treesitter.configs"
```

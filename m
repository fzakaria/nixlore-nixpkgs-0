From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: move throws to aliases
Date: Sun, 20 Jul 2025 10:02:06 +0000
Message-ID: <426639.c3094412021@nixpkgs.nixlore.dev>
In-Reply-To: <426639@nixpkgs.nixlore.dev>
References: <426639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426639#issuecomment-3094412021
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> +1 for dropping older magma, but the throw message should read something like `magma 2.6.2 has been removed. use the latest magma package.` instead - mentioning ROcm in throw is confusing especially if building with CUDA

Makes sense, changed accordingly. I also went through magma's generic builder and removed all conditionals for older than the currently only packaged version. If you want to keep any of that, I can revert things there. Let me know.

(another force push fixed treefmt)

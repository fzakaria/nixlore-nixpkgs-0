From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Thu, 01 Jan 2026 13:29:27 +0000
Message-ID: <471079.c3703695822@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#issuecomment-3703695822
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@detroyejr I updated ark to 0.1.222 and used your solution: setting JUPYTER_PATH in the wrapper. As I tested with nix-shell it works perfectly fine, but I'm not fully understand how setup hook in nix works. How do we use the wrapper and other editor like Jupyter/Zed in `configuration.nix`? Will this env be in system-wide level?

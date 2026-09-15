From: "gabbieblue" <gabbieblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/headscale: Config file is not generated based on settings option
Date: Tue, 15 Sep 2026 11:12:42 +0000
Message-ID: <558017.c5679234626@nixpkgs.nixlore.dev>
In-Reply-To: <558017@nixpkgs.nixlore.dev>
References: <558017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558017#issuecomment-5679234626
X-GitHub-Login: gabbieblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for explaining that, I was confused as to why it wasn't changing `/etc/headscale/config.yaml`
As I said previously, running `sudo headscale configtest` shows that the config in the settings submodule above does not apply, the only workaround I have found for this is overriding `environment.etc"headscale/config.yaml"` with my own yaml config file, since the module does not seem to apply my config.

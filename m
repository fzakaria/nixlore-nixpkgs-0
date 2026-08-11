From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: (latest - 0.6.25) fails to launch on aarch64-darwin (MacOS M4 chip)
Date: Tue, 11 Aug 2026 01:17:36 +0000
Message-ID: <440824.c5247923870@nixpkgs.nixlore.dev>
In-Reply-To: <440824@nixpkgs.nixlore.dev>
References: <440824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440824#issuecomment-5247923870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to set DATA_DIR outside the nix store, but generally the package is only really tested on NixOS together with the module.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kea: dhcp4-server not compiled with mysql support
Date: Thu, 04 Dec 2025 15:47:33 +0000
Message-ID: <466833.c3612892540@nixpkgs.nixlore.dev>
In-Reply-To: <466833@nixpkgs.nixlore.dev>
References: <466833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466833#issuecomment-3612892540
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a regression from 25.05 to 25.11. Will investigate.

The likely culprit is the 3.0.0 upgrade and the build system change to meson.

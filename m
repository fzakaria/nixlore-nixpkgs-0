From: "mlaga97" <mlaga97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.cockpit: Default settings result in failed websocket connection for localhost access
Date: Mon, 07 Sep 2026 22:46:31 +0000
Message-ID: <453337.c5576342894@nixpkgs.nixlore.dev>
In-Reply-To: <453337@nixpkgs.nixlore.dev>
References: <453337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453337#issuecomment-5576342894
X-GitHub-Login: mlaga97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was originally discovered by clicking on the link found in Cockpit's [own documentation](https://cockpit-project.org/documentation.html) where it links to http://localhost:9090 rather than https://localhost:9090.

This issue does not present on either Ubuntu 26.04 when installing via `sudo apt install cockpit` or on Fedora Workstation 44 installing via `sudo dnf install cockpit`. In each case, both http://localhost:9090 and https://localhost:9090 work out-of-the-box without error.

It may very well be an upstream cockpit issue which happens to be patched by multiple downstream distro maintainers.

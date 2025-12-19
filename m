From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: Failed to install bootloader if /boot/loader/random-seed does not exist
Date: Fri, 19 Dec 2025 22:50:12 +0000
Message-ID: <461676.c3676927024@nixpkgs.nixlore.dev>
In-Reply-To: <461676@nixpkgs.nixlore.dev>
References: <461676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461676#issuecomment-3676927024
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone could review #472183 to get v258.3 into stable and potentially fix this nasty bug that would be much appreciated. On my machine it has caused boot entries that fail and dump into a rescue shell. The [patch that supposedly fixes this](https://github.com/systemd/systemd/commit/e83c56bfc59a8f52caec9e184a5d7d1e02c92d3e) is in v258.3.

From: "tobtobxx" <tobtobxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.printing: GTK applications freeze when opening print dialog on NixOS 25.11 (CUPS) - CLI printing works
Date: Sun, 04 Jan 2026 09:54:04 +0000
Message-ID: <475644.c3707925413@nixpkgs.nixlore.dev>
In-Reply-To: <475644@nixpkgs.nixlore.dev>
References: <475644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475644#issuecomment-3707925413
X-GitHub-Login: tobtobxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried setting `services.printing.package = pkgs-unstable.cups`, and `http://localhost:631` shows CUPS v2.4.16, but the issue still persists. does `printing.package` not work in this case?

From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.printing: GTK applications freeze when opening print dialog on NixOS 25.11 (CUPS) - CLI printing works
Date: Sun, 04 Jan 2026 10:24:12 +0000
Message-ID: <475644.c3707947198@nixpkgs.nixlore.dev>
In-Reply-To: <475644@nixpkgs.nixlore.dev>
References: <475644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475644#issuecomment-3707947198
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TobTobXX the problem doesn't seem to be introduced by the cups service, but the libcups used by the GTK Apps. So the GTK Apps have to be rebuilt against the newer libcups to fix the issue.

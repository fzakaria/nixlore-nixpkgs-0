From: "AWildLeon" <AWildLeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/technitium-dns-server: crash on service start
Date: Sat, 01 Aug 2026 10:15:44 +0000
Message-ID: <470463.c5150984903@nixpkgs.nixlore.dev>
In-Reply-To: <470463@nixpkgs.nixlore.dev>
References: <470463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470463#issuecomment-5150984903
X-GitHub-Login: AWildLeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RadxaYuntian 
Can you try with: `systemd.services.technitium-dns-server.WorkingDirectory = "%S/technitium-dns-server";` set too

because then its related to #542763

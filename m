From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration: 100% cpu usage
Date: Wed, 17 Jun 2026 19:12:50 +0000
Message-ID: <527469.c4734282349@nixpkgs.nixlore.dev>
In-Reply-To: <527469@nixpkgs.nixlore.dev>
References: <527469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527469#issuecomment-4734282349
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting the same error when running `nixos-rebuild switch` but `systemctl restart systemd-logind` fixed it for me.

From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ly: v1.1.x fails to launch with error `etc/ly/setup.sh doesn't exist`
Date: Sat, 02 May 2026 23:34:54 +0000
Message-ID: <438679.c4364954037@nixpkgs.nixlore.dev>
In-Reply-To: <438679@nixpkgs.nixlore.dev>
References: <438679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438679#issuecomment-4364954037
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zacharyarnaise are you still effectively maintaining `ly` in `nixpkgs`? do you have any interest in updating the `ly` module with the changes from #512045? that should resolve this issue.

the `1.5.0` release will also [include](https://codeberg.org/fairyglade/ly/issues/965) the ability to write to `syslog` which _may_ benefit the nixos module... eliminating the `systemd-cat` hack

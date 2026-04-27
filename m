From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add soft-reboot.target and systemd-soft-reboot.service
Date: Mon, 27 Apr 2026 20:30:28 +0000
Message-ID: <514100.c4330244091@nixpkgs.nixlore.dev>
In-Reply-To: <514100@nixpkgs.nixlore.dev>
References: <514100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514100#issuecomment-4330244091
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please do `nixos-rebuild boot`and then `systemctl soft-reboot`

Does it end up in the new generation? very unlikely.

From: "mattdale77" <mattdale77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gdm: UID mismatch of gdm-greeter-* users due to update
Date: Mon, 08 Jun 2026 22:40:32 +0000
Message-ID: <525919.c4654174741@nixpkgs.nixlore.dev>
In-Reply-To: <525919@nixpkgs.nixlore.dev>
References: <525919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525919#issuecomment-4654174741
X-GitHub-Login: mattdale77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too experience this error.

Will changing the UIDs manaually in /etc/passwd have any side effects?

If it's relevant, the filie /var/lib/nixos/uid-map still contains gdm-greeter-1

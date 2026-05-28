From: "shibahex" <shibahex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] partydeck: init at 0.8.6
Date: Thu, 28 May 2026 18:45:25 +0000
Message-ID: <522351.c4567197410@nixpkgs.nixlore.dev>
In-Reply-To: <522351@nixpkgs.nixlore.dev>
References: <522351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522351#issuecomment-4567197410
X-GitHub-Login: shibahex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay removing util-linux from runtimePath fixed the umount privileged problems, I think it shadowed the umount with different permissions that caused umount to fail when the rust code called it. I will be testing out more games, but I fixed the main issues.

- Umount failing.
- Goldberg emu fork not linked.

From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nordvpn: add meshnet support
Date: Tue, 10 Nov 2026 16:45:20 +0000
Message-ID: <576413.c6773316238@nixpkgs.nixlore.dev>
In-Reply-To: <576413@nixpkgs.nixlore.dev>
References: <576413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576413#issuecomment-6773316238
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to **libtelio 6.2.5**. Verified the following:
- Tests pass on x86_64
- Connect via all three protocols using both cli and gui
- List meshnet peers
- Fileshare to and from VM
- SSH from VM to another meshnet peer

@novalkun could you test the changes on your setup?

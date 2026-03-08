From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modular services: factor out `systemd.mainExecStart`
Date: Sun, 08 Mar 2026 23:19:29 +0000
Message-ID: <490662.c4020237948@nixpkgs.nixlore.dev>
In-Reply-To: <490662@nixpkgs.nixlore.dev>
References: <490662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490662#issuecomment-4020237948
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `credentialFlags` is now used only in that `ghostunnel`, but given it seems intended to pass as flags file paths of systemd secrets, its potential use would seem broader, perhaps.

until such further need emerges tho, perhaps this could be closed, if we are to believe premature optimization is the root of all evil.

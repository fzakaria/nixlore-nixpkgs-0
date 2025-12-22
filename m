From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scion: remove activation script
Date: Mon, 22 Dec 2025 15:41:52 +0000
Message-ID: <473319.c3682617676@nixpkgs.nixlore.dev>
In-Reply-To: <473319@nixpkgs.nixlore.dev>
References: <473319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473319#issuecomment-3682617676
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-vdp No, because there has been no testing of any programs that use the socket, so we don't know whether it works. I'm running your changes through this VM test but based on the time when the scion applications actually used the dispatcher socket, so that it actually gets tested now.

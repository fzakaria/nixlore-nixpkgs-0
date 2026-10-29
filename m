From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nordvpn: order nordvpnd after its socket
Date: Thu, 29 Oct 2026 11:56:31 +0000
Message-ID: <580056.c6495988757@nixpkgs.nixlore.dev>
In-Reply-To: <580056@nixpkgs.nixlore.dev>
References: <580056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580056#issuecomment-6495988757
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Verified correct coupling between `nordvpnd` and `nordvpnd.socket`: stopping/starting the former enforces the same for the latter.
- Verified connection over all three protocols via cli and gui.
 
Ty.

From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.desktopManager.plasma6: Polkit rule for lockscreen fingerprint not correct
Date: Fri, 08 May 2026 09:16:09 +0000
Message-ID: <517804.c4405234503@nixpkgs.nixlore.dev>
In-Reply-To: <517804@nixpkgs.nixlore.dev>
References: <517804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517804#issuecomment-4405234503
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like for some reason your session isn't considered "active" by logind.

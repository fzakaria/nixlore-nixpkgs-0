From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/plasma-login-manager: Sessions are not read/listed correctly
Date: Fri, 27 Mar 2026 04:59:25 +0000
Message-ID: <503852.c4140199861@nixpkgs.nixlore.dev>
In-Reply-To: <503852@nixpkgs.nixlore.dev>
References: <503852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503852#issuecomment-4140199861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you reboot after changing your session files?

The plasma session comes from https://github.com/NixOS/nixpkgs/blob/59dc066b12b54abf3e085a872ac5ef8a8223d0b3/nixos/modules/services/desktop-managers/plasma6.nix#L303 , so that is probably stale as those are not refreshed with rebuilds.

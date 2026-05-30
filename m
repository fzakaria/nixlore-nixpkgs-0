From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gdm: UID mismatch of gdm-greeter-* users due to update
Date: Sat, 30 May 2026 13:52:41 +0000
Message-ID: <525919.c4583015530@nixpkgs.nixlore.dev>
In-Reply-To: <525919@nixpkgs.nixlore.dev>
References: <525919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525919#issuecomment-4583015530
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will show up on every rebuild, because the uid gets set in the NixOS config (when it wasn't before), and the UID isn't getting changed (as the warning notes).

Also, 2-5 is 4 users, btw 🙂

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for desktop service daemons
Date: Mon, 05 Oct 2026 16:39:11 +0000
Message-ID: <569817.c5998829551@nixpkgs.nixlore.dev>
In-Reply-To: <569817@nixpkgs.nixlore.dev>
References: <569817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569817#issuecomment-5998829551
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit surprised you merged this already, did you test it with all involved components?

I built-tested and am fairly confident for Flatpak, VTE, sddm given my expertise in how they work. For the rest, I figured they were low risk and we can always revert if the assumptions they make only use of the libraries got wrong.

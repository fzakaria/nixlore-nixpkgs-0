From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Fri, 11 Sep 2026 16:20:30 +0000
Message-ID: <527821.c5637404785@nixpkgs.nixlore.dev>
In-Reply-To: <527821@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#issuecomment-5637404785
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

completely missed [this comment](https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3894193497) as it turns out so I addressed that, now use `services.iocaine.settings.firewall.enable` instead of `services.iocaine.enableFirewall`

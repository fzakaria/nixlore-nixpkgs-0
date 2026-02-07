From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add enableHardening option
Date: Sat, 07 Feb 2026 09:30:20 +0000
Message-ID: <484382.c3864023806@nixpkgs.nixlore.dev>
In-Reply-To: <484382@nixpkgs.nixlore.dev>
References: <484382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484382#issuecomment-3864023806
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Sorry for the delay, didn't get around to testing it during the week ...

With your commit, the diff to my previous unit is minimal:

https://github.com/user-attachments/assets/484c3176-5101-44a5-8b57-94e3bef11073

and **the connection works**, so from my perspective this resolves the issue. I'm fine with keeping the default enabled, people with these kinds of complex network setups will probably find the toggle.

Code looks fine, and I support your explicit use of `ExecStartPre` over more systemd magic.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: warn about trustedInterfaces
Date: Fri, 24 Oct 2025 10:17:20 +0000
Message-ID: <454518.c3442357404@nixpkgs.nixlore.dev>
In-Reply-To: <454518@nixpkgs.nixlore.dev>
References: <454518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454518#issuecomment-3442357404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would now require an opt-in (of sorts)

But we have no way of opting out which makes this option kinda rubber stamping and work for everyone. People who actively use tailscale have only three options:
- ignore the warning (not great, as warnings should not be ignored for a long time)
- rubber stamp
- disable tailscale 

It would be great if we could make the firewall work instead.

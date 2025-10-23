From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: warn about trustedInterfaces
Date: Thu, 23 Oct 2025 23:24:24 +0000
Message-ID: <454518.c3439734770@nixpkgs.nixlore.dev>
In-Reply-To: <454518@nixpkgs.nixlore.dev>
References: <454518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454518#issuecomment-3439734770
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it might be annoying, but it just issues a warning and does not require immediate action on `nixos-rebuild`.

Tailscale still bypasses the NixOS firewall in ways which might not be expected by the user and would now require an opt-in (of sorts) so they are at least are made actively aware that their existing firewall is effectively disabled.

*Edit: Maybe the warning could also contain a hint to the user to instead configure their firewall with ACLs. (But the ACL might not be in control of the host's user, but the network admin.)*

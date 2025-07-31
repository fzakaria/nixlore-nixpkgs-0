From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Thu, 31 Jul 2025 01:28:25 +0000
Message-ID: <426875.c3138285992@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#issuecomment-3138285992
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can anyone confirm that they have been able to successfully test this module?

I’ve been trying to setup a minimal test case equivalent to the stock fail2ban rule (watch logs via journald, monitor for failed SSH logins, ban via iptables).

However, I have not been successful so far.
I don’t understand how the `api` options work, as there doesn’t appear to be an `api` option definition.

Additionally, doesn’t `crowdsec-firewall-bouncer` also need a module?
Should it be handled as a part of this module? `services.crowdsec.firewall-bouncer.enable`?

EDIT:
I forgot that @rharish101 reported testing the module.
Did you need to create a custom service definition for `crowdsec-firewall-bouncer`?

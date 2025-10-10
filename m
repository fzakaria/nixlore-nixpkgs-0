From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: add support for DNS-SD configuration files
Date: Fri, 10 Oct 2025 23:49:15 +0000
Message-ID: <450842.c3392603725@nixpkgs.nixlore.dev>
In-Reply-To: <450842@nixpkgs.nixlore.dev>
References: <450842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450842#issuecomment-3392603725
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get `nixosTests.avahi-with-resolved` to pass because of the following error but it doesn't seem related to my work
```
one # bash: line 1: avahi-resolve-host-name: command not found
```

I think we'd want the user to know they have to open the firewall for UDP 5353 for mDNS to work properly, I was trying to find a good name for an additional field but maybe just documenting it is enough

Is this change significant enough for inclusion in the release notes?

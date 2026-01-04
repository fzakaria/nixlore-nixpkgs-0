From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crowdsec-firewall-bouncer: use cscli from the nix store instead of /run/current-system/sw/bin
Date: Sun, 04 Jan 2026 12:58:23 +0000
Message-ID: <476312.c3708065527@nixpkgs.nixlore.dev>
In-Reply-To: <476312@nixpkgs.nixlore.dev>
References: <476312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476312#issuecomment-3708065527
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I need to make some more tests, as my firewall bouncer registration service is crashing today:

```
1:54 PM
crowdsec-firewall-bouncer-register.service: Failed at step NAMESPACE spawning /nix/store/ai8rlr9sb4yak4ahk6mzkfn2f73lhxy9-unit-script-crowdsec-firewall-bouncer-register-start/bin/crowdsec-firewall-bouncer-register-start: No such file or directory
(er-start)
1:54 PM
crowdsec-firewall-bouncer-register.service: Failed to set up mount namespacing: /var/lib/private/crowdsec: No such file or directory
(er-start)
```

I'll confirm if this change is causing the problem ASAP.

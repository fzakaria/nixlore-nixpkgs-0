From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 25 Mar 2026 11:57:10 +0000
Message-ID: <446307.c4126007683@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4126007683
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have also observed that `cscli metrics` is not being populated with all the types, it just shows appsec and firewall bouncer ones, whereas before it showed acquisitions, parsers, etc.

I'm confused. I can reproduce that (I'm actually getting an empty output).
Any ideas what you should configure/check to get the "normal" output?

Found the issue... one option was missing here....

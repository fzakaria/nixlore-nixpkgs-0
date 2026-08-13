From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change networking.firewall.checkReversePath to "loose"
Date: Thu, 13 Aug 2026 08:24:25 +0000
Message-ID: <550306.c5277883359@nixpkgs.nixlore.dev>
In-Reply-To: <550306@nixpkgs.nixlore.dev>
References: <550306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550306#issuecomment-5277883359
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this be mentioned in the release notes?

Thank your for reviewing my PR. :) I tend to say yes to release notes. This probably only affects a very small number of people:

- with elaborate network configurations
- who explicitly want this setting to stay `strict` *and*
- have not set it explicitly in their configurations

So the group of people is likely very small, but they should get informed I think.

Can I add release notes in this PR or how does it work?

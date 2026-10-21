From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.29.1 -> 1.29.2
Date: Wed, 21 Oct 2026 17:58:33 +0000
Message-ID: <576835.c6322885390@nixpkgs.nixlore.dev>
In-Reply-To: <576835@nixpkgs.nixlore.dev>
References: <576835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576835#issuecomment-6322885390
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be prioritized/merged asap because it fixes the critical security issue https://www.cve.org/CVERecord?id=CVE-2026-111943 / https://rustsec.org/advisories/RUSTSEC-2026-0382.html as the PR description also mentions.

Also I would say this should be backported to stable, for the same reason.

Edit: Is there a label for security-relevant PRs?

From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdktf-cli: fix: use nodejs_20
Date: Wed, 11 Feb 2026 08:12:43 +0000
Message-ID: <489273.r3783363139@nixpkgs.nixlore.dev>
In-Reply-To: <489273@nixpkgs.nixlore.dev>
References: <489273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489273#pullrequestreview-3783363139
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for submitting this! I raised https://github.com/NixOS/nixpkgs/pull/483989 a while ago to use nodejs_22 instead of 24, but no one merged it. That fixes things on some arches, but I didn't realise others needed 20 (node-pty-prebuilt-multiarch claims that 22 should work).

By the way, even though Hashicorp aren't maintaining this anymore, there is a fork maintaining it (https://github.com/open-constructs/cdk-terrain), but they haven't released a new version yet, so there didn't seem any point updating the derivation to point to that yet.

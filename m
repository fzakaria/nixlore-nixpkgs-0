From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graylog: tracking issue
Date: Wed, 18 Mar 2026 21:46:38 +0000
Message-ID: <499333.c4085766050@nixpkgs.nixlore.dev>
In-Reply-To: <499333@nixpkgs.nixlore.dev>
References: <499333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499333#issuecomment-4085766050
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @robertjakub, thank you for picking up the initiative.

> 25.11: remove 6.0/6.1

As mentioned in #499866, please split adding 6.3 and removing 6.0 and 6.1 into two separate PRs, as we cannot introduce these breaking changes in 25.11.

> 26.05: should we also keep the 6.3?

I vote against it. Let's keep nixpkgs clean

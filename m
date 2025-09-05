From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] amazon-ssm-agent: use `util-linuxMinimal`
Date: Fri, 05 Sep 2025 13:50:23 +0000
Message-ID: <440327.c3258426240@nixpkgs.nixlore.dev>
In-Reply-To: <440327@nixpkgs.nixlore.dev>
References: <440327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440327#issuecomment-3258426240
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the rationale?

SSM calls out to util Linux binaries. Idk if it's "safe" to swap it out with a less featureful one

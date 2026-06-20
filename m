From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ly: Not possibe to define custom commands or labels
Date: Sat, 20 Jun 2026 01:25:05 +0000
Message-ID: <533271.c4755876946@nixpkgs.nixlore.dev>
In-Reply-To: <533271@nixpkgs.nixlore.dev>
References: <533271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533271#issuecomment-4755876946
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Right, labels and custom sections aren't supported in nixos module. When
the module is created, there is no a such feature.

We should add a new option for labals or rewrite the settings for ini config.

PR is welcome.

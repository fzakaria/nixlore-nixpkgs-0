From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kilo: init at 7.3.40; kilocode-cli: drop package
Date: Mon, 08 Jun 2026 22:25:26 +0000
Message-ID: <515146.c4654077210@nixpkgs.nixlore.dev>
In-Reply-To: <515146@nixpkgs.nixlore.dev>
References: <515146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515146#issuecomment-4654077210
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should the package be outright dropped, or marked with `knownVulnerabilities` on 26.05?

From a very cursory look, I would hazard a guess it is likely to be having more than the one linked CVE that could apply.

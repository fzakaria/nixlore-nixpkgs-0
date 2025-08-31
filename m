From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Automatically notify/request review of maintainers for dependents affected by the addition of knownVulnerabilities
Date: Sun, 31 Aug 2025 04:45:27 +0000
Message-ID: <438368.c3239755643@nixpkgs.nixlore.dev>
In-Reply-To: <438368@nixpkgs.nixlore.dev>
References: <438368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438368#issuecomment-3239755643
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Turns out that's wrong, because we continue to eval insecure packages. Thus we can't easily "see" these.

Hmm, but we don’t for unfree packages, right? Why the divergence?

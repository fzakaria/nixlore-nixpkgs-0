From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Mon, 15 Dec 2025 15:28:16 +0000
Message-ID: <428206.c3656260928@nixpkgs.nixlore.dev>
In-Reply-To: <428206@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#issuecomment-3656260928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Our suggestion would be to use Apache-2.0 with a clear note about the branding assets. We would like to avoid `unfreeRedistributable`, as that would incorrectly suggest that Graphite itself is non-FOSS. If this approach is not acceptable, we would appreciate guidance on the preferred way to represent this case in nixpkgs.

We lack the technicalities to express that currently. sorry.

> As an alternative, we could make the application fetch the icons on first launch, but this would noticeably degrade the user experience.

That will likely not work well with desktop icons in desktop suites.

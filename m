From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plotly: disable Darwin test that needs osascript
Date: Fri, 24 Oct 2025 21:30:10 +0000
Message-ID: <455368.c3444977500@nixpkgs.nixlore.dev>
In-Reply-To: <455368@nixpkgs.nixlore.dev>
References: <455368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455368#issuecomment-3444977500
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have a darwin machine to test this but LGTM

It's a Catch-22: this is needed so the Kaleido fix will pass nixpkgs-review, and the Kaleido fix is needed so this would pass.

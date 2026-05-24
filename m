From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Sun, 24 May 2026 05:40:30 +0000
Message-ID: <522847.r4351862339@nixpkgs.nixlore.dev>
In-Reply-To: <522847@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#pullrequestreview-4351862339
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for this, this does seem to fix the local build, and should fix the hydra build as it no longer requires the xcode cli tools installed. Just a few questions I had regarding the implementation. Sadly, I can't seem to run a nixpkgs-review session. Gonna have a further look at this tonight to see if there's something I'm missing.

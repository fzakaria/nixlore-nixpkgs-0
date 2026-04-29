From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Wed, 29 Apr 2026 02:58:16 +0000
Message-ID: <435169.r4193571770@nixpkgs.nixlore.dev>
In-Reply-To: <435169@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#pullrequestreview-4193571770
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I've opened an alternative PR #514623 that improves the package in a number of ways:
- fixing the license
- avoiding depending on X11/Wayland packages (the lsp is headless, it has no need for graphical stuff!)
- does not use the deprecated `kotlin-lsp.sh` launcher, but properly wraps the `intellij-server` as instructed in upstream project
- adding support for `.sit` archives used for MacOS
- adding version check to ensure the binary works in `installCheck` phase

From: "diwangs" <diwangs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Fri, 24 Jul 2026 21:48:31 +0000
Message-ID: <537215.c5074740683@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5074740683
X-GitHub-Login: diwangs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `pipewire` specifically: it is needed by Chromium, but not by Claude Desktop itself. Computer Use is not available on Linux yet (see [docs](https://code.claude.com/docs/en/desktop-linux), bottom section). If an update were to enable it, we could add it then.

@minegameYTB @ooonea I'll create a self-add PR soon!

From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.authelia: assertion triggers when authelia instance is disabled
Date: Sun, 26 Jul 2026 06:52:30 +0000
Message-ID: <539408.c5082431593@nixpkgs.nixlore.dev>
In-Reply-To: <539408@nixpkgs.nixlore.dev>
References: <539408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539408#issuecomment-5082431593
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mfortner If you put the `@...` inside code blocks, maintainers are not notified (which is why I did not see this before I searched for authelia issues manually).

Indeed, the assertions are checked for all instances instead of only the enabled ones. I'll fix this

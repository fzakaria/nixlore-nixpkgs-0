From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 00:53:23 +0000
Message-ID: <477048.c3857188007@nixpkgs.nixlore.dev>
In-Reply-To: <477048@nixpkgs.nixlore.dev>
References: <477048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477048#issuecomment-3857188007
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, want me to try the `cryptsetupWithSystemd` approach where we leave the current cryptsetup alone and add an alias? I think that will probably be the most friendly for closure size while letting us use the systemd version in contexts that could benefit from it.

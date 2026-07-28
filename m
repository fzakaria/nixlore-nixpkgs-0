From: "LucasOe" <LucasOe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Tue, 28 Jul 2026 21:53:39 +0000
Message-ID: <540530.c5110082422@nixpkgs.nixlore.dev>
In-Reply-To: <540530@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#issuecomment-5110082422
X-GitHub-Login: LucasOe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noctalia Greeter also uses polkit for syncing configuration from Noctalia[^1]. Maybe consider adding `security.polkit.enable = mkDefault true;`, although this option should be enabled by most desktop environments or compositors already.

[^1]: https://docs.noctalia.dev/v5/greeter/?section=installing#installing

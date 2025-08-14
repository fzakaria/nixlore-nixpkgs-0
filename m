From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: fetch SSH submodules as HTTPS
Date: Thu, 14 Aug 2025 14:22:30 +0000
Message-ID: <433681.c3188641683@nixpkgs.nixlore.dev>
In-Reply-To: <433681@nixpkgs.nixlore.dev>
References: <433681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433681#issuecomment-3188641683
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this exists:

```ini
[url "https://github.com/"]
	insteadOf = ssh://git@github.com/
[url "https://gitlab.com/"]
	insteadOf = ssh://git@github.com/
```

But we would need to list every git forge on the planet. Also, this made me notice that my regex doesn't handle ssh://

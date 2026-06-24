From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: avoid references to original version
Date: Wed, 24 Jun 2026 09:09:00 +0000
Message-ID: <518279.c4787651198@nixpkgs.nixlore.dev>
In-Reply-To: <518279@nixpkgs.nixlore.dev>
References: <518279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518279#issuecomment-4787651198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Meaning while this does reduce the resulting closure for those few users, most of them will still end up with both copies on their disk. But this is fine.

It helps when remote building I think.

At least for me 

```
chromium-unwrapped: -673.2 MiB
```

so worth it.

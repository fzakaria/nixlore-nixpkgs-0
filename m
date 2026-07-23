From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libghostty-vt: 0.1.0-unstable-2026-05-03 -> 0.1.0-unstable-2026-07-20
Date: Thu, 23 Jul 2026 15:40:04 +0000
Message-ID: <544438.c5060381809@nixpkgs.nixlore.dev>
In-Reply-To: <544438@nixpkgs.nixlore.dev>
References: <544438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544438#issuecomment-5060381809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it wants to use /bin/cp when the sandbox is turned on.

```
  libghostty-vt> _: /bin/cp: Operation not permitted
  libghostty-vt> error: stderr:
  libghostty-vt> _: /bin/cp: Operation not permitted
```

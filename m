From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] paperless-ngx: 2.17.1 -> 2.18.1
Date: Mon, 18 Aug 2025 01:45:44 +0000
Message-ID: <434598.c3194849932@nixpkgs.nixlore.dev>
In-Reply-To: <434598@nixpkgs.nixlore.dev>
References: <434598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434598#issuecomment-3194849932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex any idea why pnpm hangs at ng build here?

When stracing I just get:

```
write(2, "\33[1A", 4)                   = 4
write(2, "\33[0K", 4)                   = 4
write(2, "\33[1A", 4)                   = 4
write(2, "\33[0K", 4)                   = 4
write(2, "\33[1A", 4)                   = 4
write(2, "\33[0K", 4)                   = 4
write(2, "\33[1A", 4)                   = 4
write(2, "\33[0K", 4)                   = 4
write(2, "\33[1A", 4)                   = 4
write(2, "\33[0K", 4)                   = 4
```

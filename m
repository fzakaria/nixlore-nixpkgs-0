From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxide-rs: 0.12.0+20250604.0.0 -> 0.13.0+20250730.0.0
Date: Fri, 15 Aug 2025 15:54:23 +0000
Message-ID: <433779.c3191996929@nixpkgs.nixlore.dev>
In-Reply-To: <433779@nixpkgs.nixlore.dev>
References: <433779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433779#issuecomment-3191996929
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick test against actual oxide rack works as expected:

```
$ oxide version
Oxide CLI 0.13.0+20250730.0.0
Oxide API: 20250730.0.0
$ oxide ping
{
  "status": "ok"
}
$ oxide project list
...
```

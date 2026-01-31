From: "Renna42" <Renna42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscreen: init at 1.1.0
Date: Sat, 31 Jan 2026 17:37:19 +0000
Message-ID: <483633.c3828889730@nixpkgs.nixlore.dev>
In-Reply-To: <483633@nixpkgs.nixlore.dev>
References: <483633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483633#issuecomment-3828889730
X-GitHub-Login: Renna42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can pin to python 3.11 for now, and please create an issue upstream.

I have added
```
npmRebuildFlags = [ "--ignore-scripts" ];
```
It should be fixed now.

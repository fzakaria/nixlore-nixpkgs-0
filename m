From: "dabao1955" <dabao1955@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruri: 3.8 -> 3.9.1
Date: Sun, 17 Aug 2025 03:29:56 +0000
Message-ID: <433118.c3194097978@nixpkgs.nixlore.dev>
In-Reply-To: <433118@nixpkgs.nixlore.dev>
References: <433118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433118#issuecomment-3194097978
X-GitHub-Login: dabao1955
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like upstream tries to install to /usr/bin. For some reasons when building locally it will try to install to /var/empty/bin. Could you create a patch to fix this and maybe upstream it?
> 
> https://github.com/RuriOSS/ruri/blob/v3.9.1/CMakeLists.txt#L200-L219

I'm afraid I won't be able to reproduce it.

```
[0/1] Install the project...
-- Install configuration: ""
-- Installing: /usr/bin/ruri
```

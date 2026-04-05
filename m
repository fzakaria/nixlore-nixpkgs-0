From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttplug-lite: init at 2.5.5
Date: Sun, 05 Apr 2026 18:53:05 +0000
Message-ID: <507021.c4189351793@nixpkgs.nixlore.dev>
In-Reply-To: <507021@nixpkgs.nixlore.dev>
References: <507021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507021#issuecomment-4189351793
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to understand why the CI stuff failed, and im kinda baffled. Why are the darwin builds faling? I specifically limited this package to Linux via `platforms = lib.platforms.linux;` and then why are the linux things failing with some weird error about libX11, but when i build this locally it works fine.

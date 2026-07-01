From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2026.3 -> 1.2026.6, build from source
Date: Wed, 01 Jul 2026 19:03:29 +0000
Message-ID: <534611.c4859181084@nixpkgs.nixlore.dev>
In-Reply-To: <534611@nixpkgs.nixlore.dev>
References: <534611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534611#issuecomment-4859181084
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @SuperSandro2000, I missed these things and fixed them.
I also re-changed the used gradle to just `gradle`, as we don't have an explicit need for gradle 9 and this automatically updates gradle eventually when it's time, similar to jdk/jre.

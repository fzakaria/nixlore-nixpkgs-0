From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages.{elm,elm-test}: 0.19.2 -> 0.19.3
Date: Tue, 17 Nov 2026 16:58:22 +0000
Message-ID: <588358.c6954913810@nixpkgs.nixlore.dev>
In-Reply-To: <588358@nixpkgs.nixlore.dev>
References: <588358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588358#issuecomment-6954913810
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can define new function in lib namespace for patching the elm.json directly and apply it to all the packages that are failing. Pretty sure simple replace of elm version in elm.json will work in 80% of cases. It could be called something like `forceCompilerVersion`

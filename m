From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.8.3 -> 1.9.0
Date: Mon, 04 Aug 2025 07:40:20 +0000
Message-ID: <430599.c3149476146@nixpkgs.nixlore.dev>
In-Reply-To: <430599@nixpkgs.nixlore.dev>
References: <430599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430599#issuecomment-3149476146
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found one regression in my large build. Probably doesn't affect anything in-tree since not much uses the Rust stuff in Meson and Mesa built fine. https://github.com/mesonbuild/meson/issues/14869

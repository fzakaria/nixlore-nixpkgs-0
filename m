From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipse: 1.1.0 -> 1.2.1
Date: Mon, 30 Mar 2026 22:19:22 +0000
Message-ID: <484504.c4158513569@nixpkgs.nixlore.dev>
In-Reply-To: <484504@nixpkgs.nixlore.dev>
References: <484504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484504#issuecomment-4158513569
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The clipse documentation explains what dependencies users will need if building on X11, e.g. with go build -o clipse -tags linux.

These dependencies should be added to the package, to `buildInputs` or `nativeBuildInputs`, gated behind the `enableX11` option.

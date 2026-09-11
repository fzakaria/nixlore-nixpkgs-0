From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor: agents sandboxing
Date: Fri, 11 Sep 2026 20:39:56 +0000
Message-ID: <562324.c5640368663@nixpkgs.nixlore.dev>
In-Reply-To: <562324@nixpkgs.nixlore.dev>
References: <562324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562324#issuecomment-5640368663
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried adding the `bubblewrap` package to your system packages instead?

If that works, we can just add it to the wrapper in https://github.com/NixOS/nixpkgs/blob/8ce4ef6cb6f871616146b9fe26d2a5ae594e94fe/pkgs/by-name/ze/zed-editor/package.nix#L233

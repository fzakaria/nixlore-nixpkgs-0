From: "zacharyarnaise" <zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ly: ly doesn't support auto login
Date: Sun, 19 Apr 2026 12:25:00 +0000
Message-ID: <505857.c4275892889@nixpkgs.nixlore.dev>
In-Reply-To: <505857@nixpkgs.nixlore.dev>
References: <505857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505857#issuecomment-4275892889
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configuring ly's autologin using `services.displayManager.autoLogin` is supported in unstable via PR https://github.com/NixOS/nixpkgs/pull/473013
However, this PR hasn't been backported to 25.11.

NixOS 26.05 is around the corner but if it's important for you I can make a PR to backport tihs change.

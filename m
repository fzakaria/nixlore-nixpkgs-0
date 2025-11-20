From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: solarus-quest-editor: Segfaults on startup
Date: Thu, 20 Nov 2025 17:57:59 +0000
Message-ID: <463422.c3559342688@nixpkgs.nixlore.dev>
In-Reply-To: <463422@nixpkgs.nixlore.dev>
References: <463422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463422#issuecomment-3559342688
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the segfault on the `nixos-unstable` or `master`. The segfault is still present on 25.05 because the fix for https://github.com/NixOS/nixpkgs/issues/280111 was not backported. Are you sure you tried running it from unstable?

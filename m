From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: use binary wrappers on macOS
Date: Sun, 14 Dec 2025 08:22:17 +0000
Message-ID: <470636.c3650469481@nixpkgs.nixlore.dev>
In-Reply-To: <470636@nixpkgs.nixlore.dev>
References: <470636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470636#issuecomment-3650469481
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We were already using binary wrappers on Linux due to `qt5.wrapQtAppsHooks` having `makeBinaryWrapper` in its propagated build inputs, so it's not obvious from the old code that we were using binary wrappers on Linux already

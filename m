From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcef: drop
Date: Fri, 14 Nov 2025 20:08:52 +0000
Message-ID: <458774.c3534389074@nixpkgs.nixlore.dev>
In-Reply-To: <458774@nixpkgs.nixlore.dev>
References: <458774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458774#issuecomment-3534389074
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you require CEF, use cef-binary. If you need a specific file directory structure, override installPhase. No other application should depend on libcef, whether internal or external to nixpkgs. libcef has historically existed only within nixpkgs and has been improperly used in the past.

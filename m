From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 17:32:40 +0000
Message-ID: <594474.c7243098313@nixpkgs.nixlore.dev>
In-Reply-To: <594474@nixpkgs.nixlore.dev>
References: <594474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594474#issuecomment-7243098313
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, @mdaniels5757 can you give me a moment to [read up on](https://github.com/NixOS/nixpkgs/pull/539500#issuecomment-7243422207) `meta.mainDarwinApp`? at a glance i'm thinking it would be better to make `meta.mainProgram` branch based on platform, or to extend the `copyDesktopItems` hook to be platform agnostic as well (i guess it is, via `desktopToDarwinBundle`?). i'm new enough to mac that idk if those idioms are appropriate or not yet though.

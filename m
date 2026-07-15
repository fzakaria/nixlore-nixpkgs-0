From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Slint viewer: Fix macos build, compile with gettext feature
Date: Wed, 15 Jul 2026 13:13:24 +0000
Message-ID: <541996.c4980972964@nixpkgs.nixlore.dev>
In-Reply-To: <541996@nixpkgs.nixlore.dev>
References: <541996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541996#issuecomment-4980972964
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So yeah, I could reproduce the error after enabling the sandbox locally, and adding the bindgenHook seems to fix the build issue. I made it darwin-specific since linux doesn't depend on bonjour-sys (instead they rely on avahi-sys which doesn't seem to depend on bindgen). This should be good to go.

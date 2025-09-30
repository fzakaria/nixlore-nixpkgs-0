From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave.withPackages: fix null reference on darwin
Date: Tue, 30 Sep 2025 06:25:25 +0000
Message-ID: <447122.c3350152403@nixpkgs.nixlore.dev>
In-Reply-To: <447122@nixpkgs.nixlore.dev>
References: <447122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447122#issuecomment-3350152403
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh that's weird, it looks like it's trying to build `octave.withPackages` (because it inherits the `passthru.tests` from `octave`?). Let me try explicitly setting empty tests there.

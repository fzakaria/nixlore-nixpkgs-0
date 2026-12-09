From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-tauri: 2.12.6 -> 2.13.0
Date: Wed, 09 Dec 2026 09:36:08 +0000
Message-ID: <596864.r6257615929@nixpkgs.nixlore.dev>
In-Reply-To: <596864@nixpkgs.nixlore.dev>
References: <596864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596864#pullrequestreview-6257615929
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update! Why is it still draft? Anything that needs fixing before merge?

It's really a shame how the bundling/packaging for the gst-plugin works upstream. I also haven't spotted where upstream sets the additional environment variables to allow `asset` as protocol through webkit. Your packaging solution with the env var override patch looks fine for now. I definitely prefer it over the bundled object files upstream uses.

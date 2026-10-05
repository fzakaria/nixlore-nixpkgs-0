From: "DeevsDeevs" <DeevsDeevs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: restore LC_UUID on the scripting addition
Date: Mon, 05 Oct 2026 14:54:19 +0000
Message-ID: <549299.c5996998046@nixpkgs.nixlore.dev>
In-Reply-To: <549299@nixpkgs.nixlore.dev>
References: <549299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549299#issuecomment-5996998046
X-GitHub-Login: DeevsDeevs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, totally missed your ping! 🙈

Just tested on aarch64-darwin (macOS 15.7.2): built yabai from this PR's commit (`60cbe86`) and the embedded scripting-addition payload and loader both have `LC_UUID` again, while the main binary stays UUID-free. Current nixpkgs-unstable still reproduces the issue (no `LC_UUID` on either), so this fixes it.

Would really love to see this merged — currently stuck pinning yabai to an old rev as a workaround. Thanks for the fix!

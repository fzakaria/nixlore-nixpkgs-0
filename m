From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-unwrapped: Doesn't build on aarch64-darwin since June 22nd
Date: Fri, 26 Jun 2026 17:25:50 +0000
Message-ID: <535545.c4811837174@nixpkgs.nixlore.dev>
In-Reply-To: <535545@nixpkgs.nixlore.dev>
References: <535545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535545#issuecomment-4811837174
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/infra/pull/1102 includes the flake input bump that should pull the hydra fix. There's also https://github.com/NixOS/infra/pull/1104 that **seems** relevant (also dealing with GC roots cleanup) that is not merged (and doesn't seem to apply to Mac builders as currently stated).

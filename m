From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: 2025-2 -> 2026
Date: Sun, 01 Nov 2026 06:13:30 +0000
Message-ID: <579996.c6554307992@nixpkgs.nixlore.dev>
In-Reply-To: <579996@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996#issuecomment-6554307992
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't replicate the above on my Darwin box, it works fine, but the linter passthru tests do fail

```
### Missing Isabelle component: "/nix/store/xmi49mr4jnl6q76p87j68y19zw5s2pxx-isabelle-with-components-2026/share/Isabelle2026/Contents/Resources/contrib/isabelle-linter-2026-1.0.0"
*** Unknown Isabelle tool: "lint"
isabelle lint failed to report expected lint
```

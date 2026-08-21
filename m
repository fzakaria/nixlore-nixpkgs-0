From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.21.0 -> 8.24.0
Date: Fri, 21 Aug 2026 03:46:42 +0000
Message-ID: <554794.c5364943852@nixpkgs.nixlore.dev>
In-Reply-To: <554794@nixpkgs.nixlore.dev>
References: <554794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554794#issuecomment-5364943852
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin seems to fail locally with

```
signal-desktop-pnpm-deps> TimeoutError: The operation was aborted due to timeout
signal-desktop-pnpm-deps>     at new DOMException (node:internal/per_context/domexception:76:18)
signal-desktop-pnpm-deps>     at Timeout._onTimeout (node:internal/abort_controller:210:9)
signal-desktop-pnpm-deps>     at listOnTimeout (node:internal/timers:635:17)
signal-desktop-pnpm-deps>     at process.processTimers (node:internal/timers:571:7)
```

but I guess if CI passes it...

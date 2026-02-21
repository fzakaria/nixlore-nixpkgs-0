From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix runtime dependencies
Date: Sat, 21 Feb 2026 08:48:09 +0000
Message-ID: <492624.r3835402246@nixpkgs.nixlore.dev>
In-Reply-To: <492624@nixpkgs.nixlore.dev>
References: <492624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492624#pullrequestreview-3835402246
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This patch does nothing since we don't use `autoPatchelfHook` in `signal-desktop`.

> Also its weird that some `runtimeDependencies` from `signal-desktop-bin` do now show up in this build script.

It is expected since they are used to patch the bundled electron and this package uses the system electron which doesn't need patching.

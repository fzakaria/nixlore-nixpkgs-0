From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: enable strictDeps
Date: Mon, 27 Apr 2026 14:56:18 +0000
Message-ID: <509396.c4327999160@nixpkgs.nixlore.dev>
In-Reply-To: <509396@nixpkgs.nixlore.dev>
References: <509396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509396#issuecomment-4327999160
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Should we use `bashNonInteractive` instead for fixing up the shebang?

we seem to use `bash`, `bashNonInteractive` and `runtimeShell`/`runtimeShellPackage` somewhat interchangeably for this. `bashNonInteractive` makes sense to me though.

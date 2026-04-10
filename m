From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: antigravity-fhs: crash/coredump on exit
Date: Fri, 10 Apr 2026 20:51:30 +0000
Message-ID: <508746.c4226655725@nixpkgs.nixlore.dev>
In-Reply-To: <508746@nixpkgs.nixlore.dev>
References: <508746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508746#issuecomment-4226655725
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to be the https://github.com/parcel-bundler/watcher/pull/216 issue, antigravity bundles 2.5.1 while the fix is in 2.5.2 release. Doesn't seem like a packaging issue.

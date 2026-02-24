From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: add libGL to runtimeDeps
Date: Tue, 24 Feb 2026 18:00:55 +0000
Message-ID: <492985.c3953802426@nixpkgs.nixlore.dev>
In-Reply-To: <492985@nixpkgs.nixlore.dev>
References: <492985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492985#issuecomment-3953802426
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we're probably fine with `libGL`. On linux it's the same as `libGLX` and `libglvnd`.
On darwin, there is a difference: `libGL` is null (because the `OpenGL.framework` is present always AFAICT), but `libGLX` is an alias for `mesa`.

I have no idea what exactly avalonia loads on darwin, so I can't say which is better.

I'd just go with `libGL` anyways.

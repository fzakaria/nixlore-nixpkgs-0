From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_transmission=5F4:_4.0.6_=E2=86=92_4.1.0?=
Date: Tue, 27 Jan 2026 09:35:58 +0000
Message-ID: <457906.c3804120674@nixpkgs.nixlore.dev>
In-Reply-To: <457906@nixpkgs.nixlore.dev>
References: <457906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457906#issuecomment-3804120674
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, bumped to the 4.1.0 tag, though it is still not listed in [releases](https://github.com/transmission/transmission/releases) yet.

> Could we just use the third-party libraries in submodules?

We generally want to avoid vendored dependencies as they make the builds slower and patching and tracking security issues harder.

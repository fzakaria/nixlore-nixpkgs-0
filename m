From: "cthach" <cthach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: fix rdpclient linking with Go 1.26.11
Date: Mon, 16 Nov 2026 12:22:26 +0000
Message-ID: <588350.c6916290817@nixpkgs.nixlore.dev>
In-Reply-To: <588350@nixpkgs.nixlore.dev>
References: <588350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588350#issuecomment-6916290817
X-GitHub-Login: cthach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Howdy all 👋

> As upstream sooner or later also will have this problem (currently they use 1.26.7), the patch will most likely fail to apply, so their adaptation then can most likely be used here as well. Let's see how they will handle that.

Heads up, Teleport v18.11.10 is built with Go v1.26.10. The git repo doesn't reflect that yet, but the [release source](https://github.com/gravitational/teleport/releases/tag/v18.11.10) does. 

That being said, the update to Go v1.26.11 is definitely in the works and is planned for a future release. Also confirming this issue is a valid issue and we're working on resolving it.

From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Mon, 22 Jun 2026 20:19:00 +0000
Message-ID: <533961.c4772686918@nixpkgs.nixlore.dev>
In-Reply-To: <533961@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#issuecomment-4772686918
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small update: I folded the resource-path fix into this PR as well.

I initially suggested keeping this scoped to the build fix, but since `qelectrotech` currently does not build on `master`, a separate fix for #534359 would have to be stacked on this branch anyway.

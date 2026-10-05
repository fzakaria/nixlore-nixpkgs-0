From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktable: 5.6.0 -> 5.6.2
Date: Mon, 05 Oct 2026 23:44:12 +0000
Message-ID: <570649.c6005674951@nixpkgs.nixlore.dev>
In-Reply-To: <570649@nixpkgs.nixlore.dev>
References: <570649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570649#issuecomment-6005674951
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, still hangs in versionCheckHook on Darwin. Let's try with `darktable-cli` as `versionCheckProgram`.

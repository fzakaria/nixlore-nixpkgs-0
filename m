From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: add shebang fixup hook
Date: Wed, 22 Oct 2025 20:56:36 +0000
Message-ID: <449340.c3434177963@nixpkgs.nixlore.dev>
In-Reply-To: <449340@nixpkgs.nixlore.dev>
References: <449340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449340#issuecomment-3434177963
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been a long time since I have seriously done any cross compilation work, however this change looks very ad hoc. What makes python special to require this change, and not, say, perl or even shell scripts? I remember that adding bash (or runtimeShell) to buildInputs and setting strictDeps = true fixes a very similar issue for shell scripts. But my memory may be incorrect.

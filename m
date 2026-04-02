From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tpm-agent: keyutils (fixes #505869)
Date: Thu, 02 Apr 2026 02:59:32 +0000
Message-ID: <505874.c4174303801@nixpkgs.nixlore.dev>
In-Reply-To: <505874@nixpkgs.nixlore.dev>
References: <505874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505874#issuecomment-4174303801
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! Congrats on your first contrib and fix. I reviewed it and I am not going to listen to what Copilot said, and say that yes including a package in the buildInputs arg of a drv adds them as a runtime dependency, however make sure this 100% by building it and running it from /result/bin as specified in the PR template.

Good stuff!

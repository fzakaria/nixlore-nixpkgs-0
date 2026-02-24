From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: let it find zed-editor
Date: Tue, 24 Feb 2026 11:42:48 +0000
Message-ID: <493253.c3951141371@nixpkgs.nixlore.dev>
In-Reply-To: <493253@nixpkgs.nixlore.dev>
References: <493253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493253#issuecomment-3951141371
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue: https://github.com/anomalyco/opencode/issues/14444

I could patch it to look for something like `opencode-zed-launcher`, and then wrap opencode to find that. It could be a simple bash script that execs `zed "$@"` if present and `zeditor "$@"` otherwise.

Would that be a good solution?

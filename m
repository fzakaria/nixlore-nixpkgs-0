From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 08:25:41 +0000
Message-ID: <447265.c3350644438@nixpkgs.nixlore.dev>
In-Reply-To: <447265@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#issuecomment-3350644438
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't use writeShellScript, use writeScript instead. Because you shebang is #!/usr/bin/env nix-shell, not #!/usr/bin/env bash.

Thanks, that helped a lot! Was able to reproduce it by running `nix-shell --pure maintainers/scripts/update.nix --argstr package claude-code`

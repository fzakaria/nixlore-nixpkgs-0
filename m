From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: add bash to defaultShellUtils
Date: Tue, 27 Jan 2026 20:10:24 +0000
Message-ID: <464436.c3807305756@nixpkgs.nixlore.dev>
In-Reply-To: <464436@nixpkgs.nixlore.dev>
References: <464436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464436#issuecomment-3807305756
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for no activity here, could you provide more context about failing cases
- environment: NixOS, Nix on Linux, Nix on Darwin etc
- context: local development, packaging something into nixpkgs, something else
- configuration: is remote execution on, is sandboxing on, extra .bazelrc entries,..
- assumed non-hermetic dependencies (and whether relevant rulesets support making them hermetic)
- what fails: which command (on lower level: repo action, build action, test action, run action,..)
- a small illustration repository

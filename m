From: "BartWaardenburg" <BartWaardenburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallow: init at 2.101.0
Date: Fri, 19 Jun 2026 07:20:23 +0000
Message-ID: <517241.c4749374064@nixpkgs.nixlore.dev>
In-Reply-To: <517241@nixpkgs.nixlore.dev>
References: <517241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517241#issuecomment-4749374064
X-GitHub-Login: BartWaardenburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look! No, this is intentionally CLI-only, matching the existing Homebrew formula which also installs just the `fallow` binary from `crates/cli`. The `fallow-mcp` and `fallow-lsp` binaries are distributed via npm, where the MCP and editor integrations get wired up anyway, so they don't add much for a system package install. I'd rather keep this package focused on the CLI.

From: "lvitaly" <lvitaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-copilot-cli: 1.0.4 update broke the app entirely
Date: Tue, 17 Mar 2026 10:08:16 +0000
Message-ID: <500198.c4073775749@nixpkgs.nixlore.dev>
In-Reply-To: <500198@nixpkgs.nixlore.dev>
References: <500198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500198#issuecomment-4073775749
X-GitHub-Login: lvitaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@54145a, are you sure? Because I am trying to reproduce it with the `--no-auto-updates` option or the `COPILOT_AUTO_UPDATE=false` env var (see [GitHub Copilot CLI command reference](https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-command-reference)) after I've skipped `makeWrapper` in `postInstall`, and have no luck. Copilot starts with no errors.

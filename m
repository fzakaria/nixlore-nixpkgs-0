From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.llm, python3Packages.symbex: disable tests that fail due to click 8.2.0
Date: Sat, 22 Nov 2025 18:48:30 +0000
Message-ID: <454329.c3566962833@nixpkgs.nixlore.dev>
In-Reply-To: <454329@nixpkgs.nixlore.dev>
References: <454329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454329#issuecomment-3566962833
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `python3Packages.symbex` #464066
* `python3Packages.llm` reverted version breaks in the same ways, i.e. incompatibility with [code changes in click 8.2.0](https://click.palletsprojects.com/en/stable/changes/#version-8-2-0), especially:
>Keep stdout and stderr streams independent in CliRunner. Always collect stderr output and never raise an exception. Add a new output stream to simulate what the user sees in its terminal. **Removes the mix_stderr parameter in CliRunner.** [#2522](https://github.com/pallets/click/issues/2522) [#2523](https://github.com/pallets/click/pull/2523)

(Emphasis mine)

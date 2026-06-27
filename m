From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rift: init at 0.4.3
Date: Sat, 27 Jun 2026 00:51:09 +0000
Message-ID: <535471.c4814420136@nixpkgs.nixlore.dev>
In-Reply-To: <535471@nixpkgs.nixlore.dev>
References: <535471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535471#issuecomment-4814420136
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for tagging your commits as assisted. `versionCheckHook` can use flags other than `--version` and in fact tries `--help` if the former fails. Read its documentation for more info.
Running nixpkgs-review and posting the result would be helpful to signal that the package builds correctly, as I don't have a Darwin machine for testing.

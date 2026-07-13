From: "ilai-deutel" <ilai-deutel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amber-lang: 0.5.1-alpha -> 0.6.0-alpha
Date: Mon, 13 Jul 2026 16:40:13 +0000
Message-ID: <524518.c4960324384@nixpkgs.nixlore.dev>
In-Reply-To: <524518@nixpkgs.nixlore.dev>
References: <524518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524518#issuecomment-4960324384
X-GitHub-Login: ilai-deutel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cafkafk Thank you for the review, I moved the `versionCheckHook` and the `updateScript` update to another commit. 

The test changes only apply to the new version, as the `--target` flag and support for zsh, ksh, bash3.2 were added in 0.6.0-alpha (https://github.com/amber-lang/amber/pull/1000, https://github.com/amber-lang/amber/pull/1065).

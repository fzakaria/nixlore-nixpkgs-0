From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: include the `tokenizer` extension
Date: Mon, 21 Jul 2025 09:34:07 +0000
Message-ID: <427092.c3095918364@nixpkgs.nixlore.dev>
In-Reply-To: <427092@nixpkgs.nixlore.dev>
References: <427092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427092#issuecomment-3095918364
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No.

On the OP, you wrote:

> Trying to run phpactor currently on unstable channel for more than a simple --version check results in the following error

Therefore, I am asking you to implement `versionCheckHook` now that the issue has been so that we can detect the error in the future.

Why would we need to run `index:build` when a simple `--version` highlight the issue ?!

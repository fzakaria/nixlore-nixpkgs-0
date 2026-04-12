From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: enable treesitter tests
Date: Sun, 12 Apr 2026 21:25:37 +0000
Message-ID: <509368.c4232777506@nixpkgs.nixlore.dev>
In-Reply-To: <509368@nixpkgs.nixlore.dev>
References: <509368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509368#issuecomment-4232777506
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> . I didn't even realize we were skipping the tests for this long,

haha I feared you wouldn't like enabling more of the tests because it's long and might be flaky. I reran some tests and the testsuite seems much less flaky than eg 6 years ago. We could probably enable a lot more. I dont know if the vim.pack tests need internet access, they require `git` at least. We can start with this and enable more if successful. If it causes problem feel free to skip or reduce testing.

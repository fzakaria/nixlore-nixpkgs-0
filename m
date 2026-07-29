From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: wrap in an FHS environment to fix the embedded bun
Date: Wed, 29 Jul 2026 18:23:57 +0000
Message-ID: <545426.c5121889002@nixpkgs.nixlore.dev>
In-Reply-To: <545426@nixpkgs.nixlore.dev>
References: <545426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545426#issuecomment-5121889002
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this! Instead of making the `kiro-cli` package FHS, I think generally there is another `-fhs` package. Maybe this is just a refactor so that unwrapped is `kiro-cli` and the FHS one is `kiro-cli-fhs` ?

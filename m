From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llmster: init at 0.0.5-2
Date: Sun, 22 Feb 2026 13:56:57 +0000
Message-ID: <485978.c3940997996@nixpkgs.nixlore.dev>
In-Reply-To: <485978@nixpkgs.nixlore.dev>
References: <485978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485978#issuecomment-3940997996
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to the latest version (0.0.3-2). I also did some more tests on our CUDA server and the previous derivation was only capable of using the CPU for inference. Refactored the fixup phase completely and now it's working on our system with full CUDA support. I removed the draft status as I think it could be merged as-is.

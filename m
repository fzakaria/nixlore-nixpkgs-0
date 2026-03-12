From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thruster: init at 0.1.19
Date: Thu, 12 Mar 2026 13:05:11 +0000
Message-ID: <488532.c4046607480@nixpkgs.nixlore.dev>
In-Reply-To: <488532@nixpkgs.nixlore.dev>
References: <488532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488532#issuecomment-4046607480
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There doesn't seem to be a `--version` flag at all, and the `Version` variable injected via the linker flags is neither used nor declared anywhere, so I removed that line. Also rebased onto master and fixed the commit message.

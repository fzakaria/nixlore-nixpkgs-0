From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obfs4: 0.8.1 -> 0.9.0
Date: Fri, 23 Oct 2026 14:06:44 +0000
Message-ID: <577546.c6366781565@nixpkgs.nixlore.dev>
In-Reply-To: <577546@nixpkgs.nixlore.dev>
References: <577546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577546#issuecomment-6366781565
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that failing test message is scary, but apparently it's a sandbox thing. `__darwinAllowLocalNetworking = true;` fixes the tests. pushed a fix.

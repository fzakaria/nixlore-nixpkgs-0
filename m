From: "bernelius" <bernelius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] recyclarr: fix dotnetBuild and dotnetInstall race conditions by building single output
Date: Thu, 16 Jul 2026 17:26:24 +0000
Message-ID: <540119.c4994750104@nixpkgs.nixlore.dev>
In-Reply-To: <540119@nixpkgs.nixlore.dev>
References: <540119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540119#issuecomment-4994750104
X-GitHub-Login: bernelius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@josephst Thanks for the review. I applied your suggestions in c604132 — switched to src/Recyclarr.Cli/Recyclarr.Cli.csproj, removed the /m:1 install‑flag workaround, and fixed the version test.

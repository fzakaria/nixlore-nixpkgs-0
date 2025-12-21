From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gitlab.runner: add gitlab runner tests & docs (without IFD)
Date: Sun, 21 Dec 2025 16:50:49 +0000
Message-ID: <472761.r3601821255@nixpkgs.nixlore.dev>
In-Reply-To: <472761@nixpkgs.nixlore.dev>
References: <472761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472761#pullrequestreview-3601821255
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM - But:

1. Why should we chose over `useIFD` or not ? Why can't we just disable that?
2. I don't really like the idea of vendoring the file from the `NixOS/nix` project, but I guess there's no other option?

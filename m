From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intellij-idea: Fix profiler attach not working
Date: Thu, 22 Oct 2026 22:29:14 +0000
Message-ID: <556887.c6352711976@nixpkgs.nixlore.dev>
In-Reply-To: <556887@nixpkgs.nixlore.dev>
References: <556887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556887#issuecomment-6352711976
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not a Java programmer and I don't use IntelliJ IDEA but I wanted to test this since it's been open for a while.
>
> However I can't reproduce the issue, the profiler attaches just fine for me on unstable (even without this PR).

If you have nix-ld set up or are running it under a fhsEnv, it probably won't break. On my system I'm just running `intellij-idea` in the terminal and, without this PR, still run into the issue when attaching to a running Java process on latest unstable
https://github.com/user-attachments/assets/ecf07020-4405-4ceb-89e4-c66794eaf85d

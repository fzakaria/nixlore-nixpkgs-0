From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build in darwin sandbox
Date: Tue, 20 Oct 2026 17:23:58 +0000
Message-ID: <576185.c6296903136@nixpkgs.nixlore.dev>
In-Reply-To: <576185@nixpkgs.nixlore.dev>
References: <576185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576185#issuecomment-6296903136
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems I should take this opportunity to learn more about Darwin sandboxing :-) 

To clarify, this is not necessarily a blocker (the original PR would not have merged if Hydra couldn't build it), but I would prefer a more straightforward "you need to relax/disable sandboxing" error to the current build error (imo it is not at all obvious that the failure is caused by sandboxing).

Bazel 7 is hitting EoL in December, so hopefully this problem will resolve itself either way.

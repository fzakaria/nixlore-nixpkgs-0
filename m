From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: 12.5.0 -> 12.5.2
Date: Tue, 13 Jan 2026 20:35:56 +0000
Message-ID: <479610.c3746462546@nixpkgs.nixlore.dev>
In-Reply-To: <479610@nixpkgs.nixlore.dev>
References: <479610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479610#issuecomment-3746462546
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm really not sure ofborg is adding value...
> 
> I realized we're only running runner tests against latest. Should we also run them for LTS?

Huh, right, good point. The `forgejo-runner.passthru.tests` pre-date `forgejo-lts`, so that should explain why.

Thanks for following up with a commit for this!

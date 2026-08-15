From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulletty: 0.2.2 -> 0.3.0
Date: Sat, 15 Aug 2026 07:36:24 +0000
Message-ID: <552508.c5301185182@nixpkgs.nixlore.dev>
In-Reply-To: <552508@nixpkgs.nixlore.dev>
References: <552508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552508#issuecomment-5301185182
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > we could probably skip that test
> 
> Or, could we do `__darwinAllowLocalNetworking = true;` since the failing test is trying to bind to the loopback interface? I can try this soon on my macOS machine.

yeah that might do it too

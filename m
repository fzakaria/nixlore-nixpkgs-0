From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlist: skip failing test on x86_64-darwin
Date: Sat, 11 Oct 2025 15:28:31 +0000
Message-ID: <451018.c3393425357@nixpkgs.nixlore.dev>
In-Reply-To: <451018@nixpkgs.nixlore.dev>
References: <451018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451018#issuecomment-3393425357
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with this change. However, seeing from the code, the reason for this test failure might be the performance overhead caused by simulating `x86_64-darwin` on `aarch64-darwin`.
> 
> https://github.com/OpenListTeam/OpenList/blob/2bfbad28743d6ce70dbf504f1af84f321c36a6e2/pkg/task/task_test.go#L37-L63

That's probably it. Let's skip it. That's the easier solution.

From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixieditor: 2.1.1.5->2.1.2.2
Date: Fri, 31 Jul 2026 09:47:41 +0000
Message-ID: <547665.c5141573875@nixpkgs.nixlore.dev>
In-Reply-To: <547665@nixpkgs.nixlore.dev>
References: <547665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547665#issuecomment-5141573875
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the problem, we switch the csproj depending on the platform, but always generate the deps.json in linux. So the only way of fixing it I can think of, is to have two deps files and also switch them, and generate both twice. But honestly, I don't think the amount of work is worthy. 

I already tried with using both csproj at the same time, that didn't work.

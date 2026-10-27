From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2: mark broken because it will be removed
Date: Tue, 27 Oct 2026 17:39:03 +0000
Message-ID: <545066.c6449190982@nixpkgs.nixlore.dev>
In-Reply-To: <545066@nixpkgs.nixlore.dev>
References: <545066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545066#issuecomment-6449190982
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly is the plan for 26.11 here?

I believe "half-"dropping the package is not actually useful for the stable branch. We wouldn't technically be able to drop the attribute during 26.11 either. At best we can mark it as broken I guess? Why don't we just drop it properly after branch off?

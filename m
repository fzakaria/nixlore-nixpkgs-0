From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovn: 25.09.0 -> 25.09.1
Date: Fri, 12 Dec 2025 01:45:40 +0000
Message-ID: <466293.c3644543421@nixpkgs.nixlore.dev>
In-Reply-To: <466293@nixpkgs.nixlore.dev>
References: <466293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466293#issuecomment-3644543421
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out yet another test case has exactly the same cause of the problem. :)

We can backport this other patch: https://patchwork.ozlabs.org/project/ovn/patch/20251212014427.74206-1-ihar.hrachyshka@gmail.com/ (currently on review so you'll have to include it here for now).

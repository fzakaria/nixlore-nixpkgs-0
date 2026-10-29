From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai-{core,cli}: 1.15.23 -> 1.15.45
Date: Thu, 29 Oct 2026 20:08:14 +0000
Message-ID: <565450.c6507150074@nixpkgs.nixlore.dev>
In-Reply-To: <565450@nixpkgs.nixlore.dev>
References: <565450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565450#issuecomment-6507150074
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liberodark it looks like all you need is to disable those tests that try to access the network (disallowed in the build sandbox). What do you think?

From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fop: add patch to "fix" maven versions
Date: Fri, 22 May 2026 05:57:46 +0000
Message-ID: <522916.c4515573287@nixpkgs.nixlore.dev>
In-Reply-To: <522916@nixpkgs.nixlore.dev>
References: <522916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522916#issuecomment-4515573287
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to view this from the opposite side: currently maven updates results in updated fop plugins/dependencies, and this PR proposes to freeze them and not get updates? What will be the workflow for updating the (frozen) plugins?

Is the problem with requiring new mvnHash that it's not detected by CI, because it's a cached fixed output derivation? (I think if CI would detect it and say the expected new hash, it'd be fine?)

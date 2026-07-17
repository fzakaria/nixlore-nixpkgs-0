From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc: Simplify build system hack to generate "VERSION" macro
Date: Fri, 17 Jul 2026 09:52:55 +0000
Message-ID: <539260.c5001751664@nixpkgs.nixlore.dev>
In-Reply-To: <539260@nixpkgs.nixlore.dev>
References: <539260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539260#issuecomment-5001751664
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds Yeah doing `echo $version` right now only shows 1.7.4 which isn't very helpful to tell which revision you're pulling. So, assuming this works (I haven't tested it), it's definitely an improvement.

Btw, feel free to take over as the maintainer, bumping the revision or doing whatever. Besides the odd ol' script, I don't really use `rc` as shell or much at all nowadays.

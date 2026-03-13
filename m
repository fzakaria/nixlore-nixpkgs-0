From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routersploit, python3Packages.threat9-test-bed: fixes
Date: Fri, 13 Mar 2026 18:26:56 +0000
Message-ID: <499454.c4057167815@nixpkgs.nixlore.dev>
In-Reply-To: <499454@nixpkgs.nixlore.dev>
References: <499454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499454#issuecomment-4057167815
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess the problem is that there's still a reference to threat9-test-bed in the routersploit derivation. It doesn't cause an eval failure though, because it's in `nativeCheckInputs` and `doCheck = false`.
> 
> routersploit still builds, so maybe a compromise could be to disable threat9-test-bed for Python ≥3.14?

I'm open to marking `threat9-test-bench` with `disabled = pythonAtLeast "3.14";` with the same caveats about lack of maintenance. FYI 3.14 is set to become the default for 26.05.

@fabaff which would you prefer?

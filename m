From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] python3Packages.urllib3-future: skip failing tests
Date: Tue, 03 Nov 2026 01:20:44 +0000
Message-ID: <582462.c6592869507@nixpkgs.nixlore.dev>
In-Reply-To: <582462@nixpkgs.nixlore.dev>
References: <582462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582462#issuecomment-6592869507
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for confirming this on Python 3.13 as well!

The tests are already disabled unconditionally in this PR, so the workaround applies to all Python versions. The PR targets release-26.05, where we're stuck with urllib3-future 2.20.906. Updating to 2.25.905 would involve a much larger backport, so I'd prefer keeping this minimal workaround.

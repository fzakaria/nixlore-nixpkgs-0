From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.tornado
Date: Fri, 07 Nov 2025 21:05:28 +0000
Message-ID: <451233.c3504958344@nixpkgs.nixlore.dev>
In-Reply-To: <451233@nixpkgs.nixlore.dev>
References: <451233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451233#issuecomment-3504958344
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a general build failure, it is due to timeouts during the tests and depends a lot of the performance of the machine running the builds. I can't reproduce it with the current version in nixpkgs, but I can with the PR that updates Tornado (#459387)

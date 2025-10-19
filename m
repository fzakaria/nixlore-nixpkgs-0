From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evcc: setting git commit breaks the link to release notes
Date: Sun, 19 Oct 2025 22:09:53 +0000
Message-ID: <453624.c3419999352@nixpkgs.nixlore.dev>
In-Reply-To: <453624@nixpkgs.nixlore.dev>
References: <453624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453624#issuecomment-3419999352
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'm suggesting is that we wouldn't specify the git reference at all, kind-of like what upstream release process does for their non-nightly versions.

See diff between https://github.com/evcc-io/evcc/blob/master/.goreleaser-nightly.yml and https://github.com/evcc-io/evcc/blob/master/.goreleaser.yml.

But I don't have resources to test this right now. I just skimmed the code and it seems like it should work (the UI prefers `GitCommit` over `Version` if its available.)

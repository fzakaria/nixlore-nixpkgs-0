From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plugins: init at 0.2.3
Date: Fri, 19 Sep 2025 20:38:03 +0000
Message-ID: <443828.r3247019533@nixpkgs.nixlore.dev>
In-Reply-To: <443828@nixpkgs.nixlore.dev>
References: <443828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443828#pullrequestreview-3247019533
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Right now this doesn't even build. It fails when trying to fetch the source with the wrong tag name. I'm a bit confused because you said you tested it. Maybe you tested a different version of the code than what you committed? Please make sure the package in the pull request works.

Also, the repository seems to include two programs. I don't see how this package would build one but not the other. I would suggest either making sure only mdbook-tabs is built, or renaming this package to mdbook-plugins like the upstream repository to reflect the fact that it includes both programs.

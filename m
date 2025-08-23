From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sat, 23 Aug 2025 15:40:59 +0000
Message-ID: <436160.r3148269566@nixpkgs.nixlore.dev>
In-Reply-To: <436160@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#pullrequestreview-3148269566
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Commit message should be `nmgui: init at 1.0.0` with colon before. Also just squash the `chore` stuff into the two actually helpful commits.

In general, follow the contributing guidelines:

- https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
- https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

One thing I'm not sure is how `nmgui` should be packaged, given that it is a python application without the appropriate boilerplate.

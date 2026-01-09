From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudsmith-api: 1.8.7 -> 1.11.1
Date: Fri, 09 Jan 2026 07:40:05 +0000
Message-ID: <477246.r3642718331@nixpkgs.nixlore.dev>
In-Reply-To: <477246@nixpkgs.nixlore.dev>
References: <477246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477246#pullrequestreview-3642718331
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks. This package moves really fast, it's already on `v1.10.3` today, do you mind respinning the PR?

Also you are bumping the `cloudsmith-cli` package, not `cloudsmith-api` which is a separate wheel package at `pkgs/development/python-modules/cloudsmith-api`. Will need a change on the PR and commit title.

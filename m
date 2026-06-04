From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: provide default plugins per Maven version to buildMavenPackage
Date: Thu, 04 Jun 2026 06:49:09 +0000
Message-ID: <527061.r4425392622@nixpkgs.nixlore.dev>
In-Reply-To: <527061@nixpkgs.nixlore.dev>
References: <527061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527061#pullrequestreview-4425392622
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The overall approach looks great. (Concept ACK!)

I have couple suggestions for the documentation and would like to strongly encourage using a directory name other then `.m2` for the maven directories.

I haven't done a thorough review of everything (I pretty much skipped the python code) and would like to do that in a subsequent review.

I am also running `nixpkgs-review` on `aarch64-linux`. (something is building `chromedriver-unwrapped` so it may be awhile...)

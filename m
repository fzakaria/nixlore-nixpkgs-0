From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: packaging cleanup
Date: Sat, 09 Aug 2025 11:08:47 +0000
Message-ID: <432010.c3170621437@nixpkgs.nixlore.dev>
In-Reply-To: <432010@nixpkgs.nixlore.dev>
References: <432010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432010#issuecomment-3170621437
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. `nixosTests.buildbot` is failing to complete with these fixes, but is building successfully without the changes. The problem seems to be building python3.13-cfn-lint-1.32.1, but I can't see why these changes would affect that...

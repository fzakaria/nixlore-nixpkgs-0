From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.555.3 -> 2.568.1
Date: Sun, 12 Jul 2026 15:54:00 +0000
Message-ID: <540155.c4951810627@nixpkgs.nixlore.dev>
In-Reply-To: <540155@nixpkgs.nixlore.dev>
References: <540155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540155#issuecomment-4951810627
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, tests are blocked by jenkins-job-builder getting broken by setuptools 80 -> 82 upgrade.

It seems jenkins-job-builder does not support setuptools > 80. Should we drop it? https://opendev.org/jjb/jenkins-job-builder/src/branch/master/pyproject.toml

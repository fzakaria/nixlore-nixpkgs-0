From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: hostfix for broken nodejs 24.19
Date: Mon, 31 Aug 2026 07:42:16 +0000
Message-ID: <557949.c5475309706@nixpkgs.nixlore.dev>
In-Reply-To: <557949@nixpkgs.nixlore.dev>
References: <557949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557949#issuecomment-5475309706
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a conversation with upstream: NodeJS 24 is the *minimum* NodeJS version that is supported. 22 may work but is an unsupported configuration and untested.

Additionally, I spent some time on making a PR to fix the tests not behaving as intended, and I don't seem to be able to reproduce this?

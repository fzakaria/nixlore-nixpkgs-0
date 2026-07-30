From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashunit: update 0.40.0 -> 0.44.0
Date: Thu, 30 Jul 2026 08:37:57 +0000
Message-ID: <547099.c5128529158@nixpkgs.nixlore.dev>
In-Reply-To: <547099@nixpkgs.nixlore.dev>
References: <547099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547099#issuecomment-5128529158
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol, I have now built on linux successfully as well and had to restore one more patchShebang (bin/bashunit) and patch a new test that used `#!/usr/bin/env bash` at runtime.

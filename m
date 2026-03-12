From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse3: define alias on Darwin
Date: Thu, 12 Mar 2026 02:44:59 +0000
Message-ID: <497429.c4043521552@nixpkgs.nixlore.dev>
In-Reply-To: <497429@nixpkgs.nixlore.dev>
References: <497429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497429#issuecomment-4043521552
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I guess we need to set `-DFUSE_DARWIN_ENABLE_EXTENSIONS=0` in some more places (or patch macfuse-stubs to disable it by default).

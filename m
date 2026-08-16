From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDartApplication: fix passAsFile
Date: Sun, 16 Aug 2026 02:32:58 +0000
Message-ID: <532760.c5305348684@nixpkgs.nixlore.dev>
In-Reply-To: <532760@nixpkgs.nixlore.dev>
References: <532760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532760#issuecomment-5305348684
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the instructions at https://github.com/NixOS/nixpkgs/blob/3d015157145e288b93c69acd98a40bd6bb8fe1a6/doc/languages-frameworks/dart.section.md?plain=1#L95, it seems that `env.pubspecLockFilePath` should likely be set.

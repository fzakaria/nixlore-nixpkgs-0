From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests-stdenv-gcc-stageCompare: delay asserts
Date: Mon, 21 Jul 2025 20:57:14 +0000
Message-ID: <427205.c3098853279@nixpkgs.nixlore.dev>
In-Reply-To: <427205@nixpkgs.nixlore.dev>
References: <427205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427205#issuecomment-3098853279
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The one rebuild is expected, because the derivation doing the checksum diff is slightly changed.

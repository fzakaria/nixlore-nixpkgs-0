From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/versitygw: init module
Date: Thu, 03 Dec 2026 00:52:24 +0000
Message-ID: <593874.rc4778324142@nixpkgs.nixlore.dev>
In-Reply-To: <593874.patch.347bfa0839b6@nixpkgs.nixlore.dev>
References: <593874@nixpkgs.nixlore.dev> <593874.patch.347bfa0839b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593874#discussion_r4778324142
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/versitygw-check-s3.py b/nixos/tests/versitygw-check-s3.py

Seems unnecessary when individual shell commands should do in the test body.

From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmeters: 1.13.0 -> 1.14.0
Date: Wed, 02 Sep 2026 16:42:59 +0000
Message-ID: <558982.c5513042646@nixpkgs.nixlore.dev>
In-Reply-To: <558982@nixpkgs.nixlore.dev>
References: <558982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558982#issuecomment-5513042646
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon The `aarch64-linux` failure is due to a test that depends on some non-guaranteed floating-point behavior.
Made an issue for it: https://github.com/httpsworldview/openmeters/issues/25.

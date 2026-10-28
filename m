From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: 1.32.0 -> 1.33.1
Date: Wed, 28 Oct 2026 18:38:05 +0000
Message-ID: <580031.c6477450601@nixpkgs.nixlore.dev>
In-Reply-To: <580031@nixpkgs.nixlore.dev>
References: <580031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580031#issuecomment-6477450601
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably needs `doCheck = !stdenv.hostPlatform.isDarwin` to fix Darwin build.

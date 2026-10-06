From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: fix build against CUDA 13.3+
Date: Tue, 06 Oct 2026 08:22:50 +0000
Message-ID: <568676.c6012329908@nixpkgs.nixlore.dev>
In-Reply-To: <568676@nixpkgs.nixlore.dev>
References: <568676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568676#issuecomment-6012329908
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `nixpkgs-review` will not pick up any difference here because CUDA is not enabled by default.

I have tested this patch on my system and it allowed me to switch dependencies of e.g. `darktable` to CUDA 13.4. (CUDA 13.3 compiles OpenCV but then other dependencies will fail so ultimately I couldn't fully test it with 13.3 only.)

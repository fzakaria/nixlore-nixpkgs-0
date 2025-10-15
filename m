From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: Fix RiscV cross-compilation
Date: Wed, 15 Oct 2025 00:25:59 +0000
Message-ID: <451651.c3404084938@nixpkgs.nixlore.dev>
In-Reply-To: <451651@nixpkgs.nixlore.dev>
References: <451651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451651#issuecomment-3404084938
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Genuine question: are you planning on actually running this in RISC-V? I'm happy to approve this if it will actually be used, but I'm slightly hesitant to otherwise. It might be worth it to wait for this change to be merged upstream (assuming you have submitted it upstream), as this is quite a large patch to have to store in the git history permanently, and the version differences have the potential to cause minor behavioral differences between the nixpkg'd version and upstream.

From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix clang builds
Date: Wed, 15 Oct 2025 20:26:55 +0000
Message-ID: <449689.c3408147331@nixpkgs.nixlore.dev>
In-Reply-To: <449689@nixpkgs.nixlore.dev>
References: <449689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449689#issuecomment-3408147331
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can verify that on an M1 on Tahoe 26.0.1, the nix build command above succeeded after two failed attempts due to intermittent test issues in libuv and pytest.

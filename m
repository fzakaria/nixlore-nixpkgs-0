From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwi: init at 0.2.0
Date: Fri, 20 Nov 2026 20:49:52 +0000
Message-ID: <581960.c7050291525@nixpkgs.nixlore.dev>
In-Reply-To: <581960@nixpkgs.nixlore.dev>
References: <581960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581960#issuecomment-7050291525
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, we're still sadly blocked on `libghostty-rs` release, so that we can bump nixpkgs' `libghostty` without breaking `devenv`.

UPD: decided to work around it. `devenv` derivation unchanged.

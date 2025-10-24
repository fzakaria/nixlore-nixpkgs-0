From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaitai-struct-cpp-stl-runtime: init at 0.11
Date: Fri, 24 Oct 2025 04:32:23 +0000
Message-ID: <454243.c3441008286@nixpkgs.nixlore.dev>
In-Reply-To: <454243@nixpkgs.nixlore.dev>
References: <454243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454243#issuecomment-3441008286
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttrssreal yea just did that... 
sorry I re-pinged you without first building... your change seemed so innocuous :P
that seems less than ideal but I guess that's how CMake wants to find it with strictDeps
I tried `nativeCheckBuildInputs` and it didn't like that either.

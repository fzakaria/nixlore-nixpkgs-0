From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: 0.8.2 -> 0.9.1
Date: Thu, 15 Oct 2026 23:50:13 +0000
Message-ID: <574568.c6204696910@nixpkgs.nixlore.dev>
In-Reply-To: <574568@nixpkgs.nixlore.dev>
References: <574568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574568#issuecomment-6204696910
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this actually OOMs during linking, I'm giving this one last try with `CARGO_PROFILE_RELEASE_LTO = "thin";`, and then I'll have to find failing tests (I bet at least one tries to access network)

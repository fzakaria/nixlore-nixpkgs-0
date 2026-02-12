From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ytdl-sub-2025.11.18: Tries to run integration tests (unsafe, and non deterministic)
Date: Thu, 12 Feb 2026 15:08:35 +0000
Message-ID: <487210.c3891503544@nixpkgs.nixlore.dev>
In-Reply-To: <487210@nixpkgs.nixlore.dev>
References: <487210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487210#issuecomment-3891503544
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to build the package on `master` and on `release-25.11` both of which could be fetched from the binary cache. Using `--rebuild` succeeded as well, the tests are just a bit slow (`master` took about 2-3 minutes, `release-25.11` took about 5 minutes).

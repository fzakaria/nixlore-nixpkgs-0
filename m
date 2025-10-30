From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.warp-lang: 1.9.0 -> 1.9.1, fix build
Date: Thu, 30 Oct 2025 04:30:47 +0000
Message-ID: <456471.c3466092080@nixpkgs.nixlore.dev>
In-Reply-To: <456471@nixpkgs.nixlore.dev>
References: <456471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456471#issuecomment-3466092080
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker Thanks! You’re right. It was caused by the fact that I hadn’t enabled `cudaSupport` yet. It works now, although I still think the message is a bit confusing.

I’ll run a `nixpkgs-review` for the unit tests later. It’s a bit tricky to do right now since Torch just got upgraded and the cache is missing.

**Update**: about message #456908

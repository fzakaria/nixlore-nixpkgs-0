From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton: always support ROCm
Date: Sun, 24 Aug 2025 18:31:35 +0000
Message-ID: <436500.r3149466877@nixpkgs.nixlore.dev>
In-Reply-To: <436500@nixpkgs.nixlore.dev>
References: <436500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436500#pullrequestreview-3149466877
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Late-binding ROCm sounds great! UX question: AFAIU in the current implementation the user is expected to know they need to start Python with `ROCM_PATH` set; how do you see us communicating or alleviating that?

EDIT: I've no idea if triton needs to access any parts of cuda toolkit at build time, but if we can delay resolution for cuda as well that'd be definitely the right thing to do

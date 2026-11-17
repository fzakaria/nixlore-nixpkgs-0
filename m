From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc: alpha4 -> nightly-2026-11-09-9e85de7
Date: Tue, 17 Nov 2026 17:44:09 +0000
Message-ID: <564994.r5943594062@nixpkgs.nixlore.dev>
In-Reply-To: <564994@nixpkgs.nixlore.dev>
References: <564994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564994#pullrequestreview-5943594062
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi! thanks, sorry for the late reply; my time over the last few nights has been occupied by lots of other big builds and experiments ive been working on, so haven't had much time to test this. unfortunately, i still have not had the time to sit down and build + test, but i took a quick look over the diff. just two things stand out, and otherwise it's good from by side:
- no need for the `Co-authored-by:` trailer in the commit. as per our contributing policy, we only attribute llms using `Assisted-by:`, not `Co-authored-by:`.
- can you cut down on the comments in this file? a lot of them are redundant and say ≈essentially the same thing that the code does. the ones about system-llvm, macos frameworks, and LC_RPATH are the only ones that strike me as super valuable, and even they could maybe be trimmed down. up to your judgement, of course; when reading the code it sorta just felt like i was reading the same things duplicated in prose and code.

other than that, this looks great! thanks for sticking through it with me, especially over my long review times 😅

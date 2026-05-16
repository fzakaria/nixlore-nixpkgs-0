From: "Skullman-G" <Skullman-G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubal: init at 0.7.2
Date: Sat, 16 May 2026 18:07:52 +0000
Message-ID: <518335.c4467706208@nixpkgs.nixlore.dev>
In-Reply-To: <518335@nixpkgs.nixlore.dev>
References: <518335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518335#issuecomment-4467706208
X-GitHub-Login: Skullman-G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally don't really have a lot of experience with the `bun` ecosystem, especially since it it still very "experimental" in `nixpkgs`. I'm still running into a hash miss-match but overall the implementation looks good to me. There might be some stylistic things that could be improved but that can also be done in a follow-up. I mostly just commented on the things to get this PR in a review-able state and to fit our contributing guidelines. I'd suggest you to wait for someone else who has more experience than I do to review this PR. Sorry for not being able to help out.

For the bun installation, I oriented myself on already existing packages, which also use bun in this way.
There is also the bun2nix tool, which could potentially make this process safer.
But it currently is not included in nixpkgs.

The fact that you still get a missmatch is interesting though.
Could you tell me what system you are running the build command on?

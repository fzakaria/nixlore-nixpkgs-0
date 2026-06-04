From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herdr: init at 0.7.0
Date: Thu, 04 Jun 2026 20:34:42 +0000
Message-ID: <518310.c4625879545@nixpkgs.nixlore.dev>
In-Reply-To: <518310@nixpkgs.nixlore.dev>
References: <518310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518310#issuecomment-4625879545
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you use an LLM to try and get the tests working? I suspect so given the verbosity of the comments. We now have an LLM policy that indicates you need to be transparent and add to your commit message. https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

If you were to open this PR new today, there'd be an additional checkbox requiring you to state you did follow the policy.

I was hoping for a bit better test coverage. If we can't do better than this, out of complexity or true failures (lsof surely can be made available if needed), then I guess I agree with your initial attempt to disable checks completely.

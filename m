From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eternal-terminal: fix build
Date: Fri, 02 Oct 2026 12:17:39 +0000
Message-ID: <569401.c5952150583@nixpkgs.nixlore.dev>
In-Reply-To: <569401@nixpkgs.nixlore.dev>
References: <569401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569401#issuecomment-5952150583
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KapJI Thanks a lot for the links, I actually looked around for previous PRs or issues on this build failure but came up empty (probably fumbled the search settings somewhere).
Anyways, thanks for the workaround, I've partially incorporated the `std::invoke_result` part.

For completeness sake (regarding our automation/AI policy), given you disclosed that you used Claude Code to come up with the posted workaround: The fix is trivially deducible given even just a cursory look at the failing build logs and the [relevant documentation](https://en.cppreference.com/cpp/types/result_of). I was just going to investigate and then saw your comment, but I'd have probably arrived at a near identical solution anyways. Given the trivial nature of the fix, I think this should be fine here.
Sorry for the verbose comment on a minor issue, but I'm not using any LLMs for work on nixpkgs myself and want to ensure I'm not accidentally deviating from the policy.

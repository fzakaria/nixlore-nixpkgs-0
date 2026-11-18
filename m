From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] scantpaper: 3.0.11 -> 4.0.5
Date: Wed, 18 Nov 2026 14:16:53 +0000
Message-ID: <588469.c6981183807@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469#issuecomment-6981183807
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @kpine. 1, 2, 3 feel like no brainers and I'd gladly cherry pick them to preserve attribution, but they might need attribution if LLM assisted?

IMO, we should talk to upstream about some of the other changes:

- adding pillow to pyproject.toml
- perhaps the translation issue, although I'd want to first confirm it's not a nix/nixos quirk before bothering them. I don't think this should block landing this PR. 
- the missing icons
- I don't understand what's going on with the skipped DE locale tests. We're not skipping any tests, is upstream doing some environment sniffing to decide to skip some tests? Perhaps we should ask upstream for "no, I really mean it I want to run *all* the tests" mode? (Which would then more clearly motivate your fix)

Sorry if my message is a little all over the place, responding on my phone while jetlagged in bed at 5am.

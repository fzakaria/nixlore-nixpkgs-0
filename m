From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] chickenPackages_6: init at 6.0.0
Date: Thu, 10 Sep 2026 17:56:32 +0000
Message-ID: <552047.c5623101860@nixpkgs.nixlore.dev>
In-Reply-To: <552047@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047#issuecomment-5623101860
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought I'd stick close to the contributor guidance to appease the merge gods, but if you think it's fine to target `master` then I'm happy to rebase. Please let me know

I think master would be fine because the vast majority of packages are leaf packages (eggs) that are unlikely to be used even outside of nixpkgs.

I mentioned it because I've been trying to run a nixpkgs-review across all platforms using nixpkgs-review-gha.  I eventually managed to get it working with `-c commit`.  It failed to post the comment, but the result is here: https://github.com/corngood/nixpkgs-review-gha/actions/runs/34504198822

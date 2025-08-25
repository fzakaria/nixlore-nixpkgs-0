From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc-health-probe: init at 0.4.40
Date: Mon, 25 Aug 2025 15:15:45 +0000
Message-ID: <436778.r3151944579@nixpkgs.nixlore.dev>
In-Reply-To: <436778@nixpkgs.nixlore.dev>
References: <436778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436778#pullrequestreview-3151944579
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for the PR! Making the tests shorter is a great idea.

After considering it, I think this helper function might be a better fit within your specific test code rather than in the global test driver. We're cautious about expanding the core driver's API with helpers that are only used by a small subset of tests, as it increases the overall complexity.

Defining it as a local helper in your test suite would give you the same benefits of reuse without affecting the global scope.
Please remove the portion of your PR that extends the test driver.

Thanks again for taking the time to contribute!

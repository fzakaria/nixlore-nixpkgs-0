From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vikunja-frontend (on aarch64-linux)
Date: Wed, 07 Oct 2026 17:25:47 +0000
Message-ID: <571208.c6043156276@nixpkgs.nixlore.dev>
In-Reply-To: <571208@nixpkgs.nixlore.dev>
References: <571208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571208#issuecomment-6043156276
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Error: Test timed out in 5000ms.

This indicates to me that your build environment compute isn't acting fast enough for the tests.

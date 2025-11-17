From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fish
Date: Mon, 17 Nov 2025 21:21:28 +0000
Message-ID: <462661.c3543890494@nixpkgs.nixlore.dev>
In-Reply-To: <462661@nixpkgs.nixlore.dev>
References: <462661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462661#issuecomment-3543890494
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@snoble please ensure you're reviewing existing issues and PRs when filing new issues. 

> The fish package's test suite requires the pexpect Python module, but it is not included in the package's checkInputs. This violates the hermetic build principle - all test dependencies should be declared.

This is wrong, pexpect was already in the checkInputs of the package. Is this an LLM summarized bug report?

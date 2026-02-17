From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextflow: 24.08.0-edge -> 25.10.2
Date: Tue, 17 Feb 2026 15:07:25 +0000
Message-ID: <479574.c3915265866@nixpkgs.nixlore.dev>
In-Reply-To: <479574@nixpkgs.nixlore.dev>
References: <479574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479574#issuecomment-3915265866
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mulatta You have probably not been aware of this [PR](https://github.com/NixOS/nixpkgs/pull/402358/changes) which tackled the problem of  tracing, too. Since you are now maintaining Nextflow (in nixpkgs), it would be great if you could have a look into this. This PR also adds a new test case. I [ported](https://github.com/NixOS/nixpkgs/compare/master...rollf:nixpkgs:nextflow-tests) this test case to the current master (i.e. to a nixpkgs version that already contains your [fixes](https://github.com/NixOS/nixpkgs/commit/990ebda331f3345877e537a2b71eabd3cced8e05) from this PR here) and the test fails for the scenario where tracing _and_ docker usage is enabled (see also https://github.com/NixOS/nixpkgs/issues/350183).

I'm happy to discuss this further.

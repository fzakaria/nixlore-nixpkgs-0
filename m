From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: disable broken component tests
Date: Sun, 17 Aug 2025 12:56:23 +0000
Message-ID: <434365.c3194370187@nixpkgs.nixlore.dev>
In-Reply-To: <434365@nixpkgs.nixlore.dev>
References: <434365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434365#issuecomment-3194370187
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I had been looking at some of the tests for a while, but couldn't make heads or tails. E.g. tests that would require async tasks scheduled for "in 5 minutes" to either block the test or complete, which made e.g. the ai-task test fail.

https://github.com/NixOS/nixpkgs/pull/434473 fixes most of these tests, by replicating the upstream test environment better.

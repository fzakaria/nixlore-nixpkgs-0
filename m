From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Make a library
Date: Thu, 30 Apr 2026 18:25:41 +0000
Message-ID: <515095.c4355147041@nixpkgs.nixlore.dev>
In-Reply-To: <515095@nixpkgs.nixlore.dev>
References: <515095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515095#issuecomment-4355147041
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spiage i am a bit confused by your input in this particular PR. Your legitimate problem seems to be that nix itself does not build for you because the tests fail. But this PR is about the NixOS integration test driver, which does not seem to have to do with your described problem. Can you please confirm or am i missing something?

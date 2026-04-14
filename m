From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: use log levels
Date: Tue, 14 Apr 2026 09:31:58 +0000
Message-ID: <491742.c4242837191@nixpkgs.nixlore.dev>
In-Reply-To: <491742@nixpkgs.nixlore.dev>
References: <491742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491742#issuecomment-4242837191
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @Ma27 hmm it's a bit painful that the CI doesn't catch that. what's wrong there?

it seems like for any change on the test driver there' a long bow wave of things to run and test manually because CI won't catch it and i am sure we will forget things like this every now and then again, producing unnecessary work for the busy staging people.

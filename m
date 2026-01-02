From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Package.llm: build failure in tests
Date: Fri, 02 Jan 2026 16:22:39 +0000
Message-ID: <476258.c3705717081@nixpkgs.nixlore.dev>
In-Reply-To: <476258@nixpkgs.nixlore.dev>
References: <476258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476258#issuecomment-3705717081
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduce this. Thanks for bisecting. I am tempted to move the tests to a separate derivation because of how long they take to run, and then root cause this failure.

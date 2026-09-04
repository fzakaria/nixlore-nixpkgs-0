From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: enable tests on darwin
Date: Fri, 04 Sep 2026 04:14:46 +0000
Message-ID: <548624.c5535559050@nixpkgs.nixlore.dev>
In-Reply-To: <548624@nixpkgs.nixlore.dev>
References: <548624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548624#issuecomment-5535559050
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've stress-tested this PR on Darwin with 30 sequential/parallel rebuilds and observed no failures. So the tests don't seem as flaky as they are on Linux.

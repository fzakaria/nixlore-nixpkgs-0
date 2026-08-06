From: "mszabo-wikia" <mszabo-wikia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman: 2026.01.19.00 -> 2026.07.27.00
Date: Thu, 06 Aug 2026 21:51:07 +0000
Message-ID: <547897.c5209356073@nixpkgs.nixlore.dev>
In-Reply-To: <547897@nixpkgs.nixlore.dev>
References: <547897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547897#issuecomment-5209356073
X-GitHub-Login: mszabo-wikia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@whispersofthedawn if you figured this out in the meantime feel free to ignore this, but otherwise I suspect adding `type-cpp2-target` as an explicit dependency of `thriftmetadata` or maybe even `any_rep-cpp2-target` may help. FWIW I haven't been able to reproduce the original issue on my local so probs this is heavily dependent on # of jobs or possibly the ninja version

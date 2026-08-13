From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman: 2026.01.19.00 -> 2026.07.27.00
Date: Thu, 13 Aug 2026 01:40:39 +0000
Message-ID: <547897.c5274905660@nixpkgs.nixlore.dev>
In-Reply-To: <547897@nixpkgs.nixlore.dev>
References: <547897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547897#issuecomment-5274905660
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the whole stack builds on x86_64-linux now. had to `sed` in a missing `<string>` header (that was transitively included from fmt/core.h before) for edencommon, and vendor an open pr for fmt/core.h → fmt/format.h for watchman, but everything should be fine now.

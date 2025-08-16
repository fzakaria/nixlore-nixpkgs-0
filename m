From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: deprecate `fromHexString` on dodgy inputs
Date: Sat, 16 Aug 2025 12:37:22 +0000
Message-ID: <434218.c3193644839@nixpkgs.nixlore.dev>
In-Reply-To: <434218@nixpkgs.nixlore.dev>
References: <434218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434218#issuecomment-3193644839
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Whoops, made the regex slightly too strict… fixed and added a test to catch my mistake. We could also choose to allow longer strings of leading zeroes, but I’d prefer to permit only the minimal format that people are observably using in the wild for now, and worry about all the rest after we have closed off the rest of the input space.)

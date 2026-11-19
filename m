From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage: enable on darwin, move to by-name
Date: Thu, 19 Nov 2026 11:03:32 +0000
Message-ID: <585360.r5973798158@nixpkgs.nixlore.dev>
In-Reply-To: <585360@nixpkgs.nixlore.dev>
References: <585360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585360#pullrequestreview-5973798158
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

garage_2's integration tests fail in the sandbox on aarch64-darwin (they can't reach the local test server) and pass with the sandbox off, so it needs local networking allowed. Built on x86_64-linux and aarch64-linux.

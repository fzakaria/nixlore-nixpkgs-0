From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.libcxx: 19.1.2+apple-sdk-15.5 -> 20.1.0+apple-sdk-26.0
Date: Sat, 20 Dec 2025 18:17:49 +0000
Message-ID: <470724.c3678010918@nixpkgs.nixlore.dev>
In-Reply-To: <470724@nixpkgs.nixlore.dev>
References: <470724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470724#issuecomment-3678010918
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just switching the SDK, which gets us some newer libc++ headers and API access.

From what I recall, the source releases had some non-trivial changes that would require work to make build. I wouldn’t want to block this on that.

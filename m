From: "stephsi" <stephsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ketch: 0.14.0 -> 0.17.0
Date: Wed, 07 Oct 2026 14:57:04 +0000
Message-ID: <564213.c6040659125@nixpkgs.nixlore.dev>
In-Reply-To: <564213@nixpkgs.nixlore.dev>
References: <564213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564213#issuecomment-6040659125
X-GitHub-Login: stephsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do we want to disable the test? i'm not too familiar with Go but I checked around nixpkgs and theres a precedent for unsetting ldflags in the precheck hook if it impacts tests.

No, you are right. I think your approach in PR https://github.com/NixOS/nixpkgs/pull/570769 is more elegant, and since you've already updated to a newer version of Ketch there, I'll close this PR in favor of yours.

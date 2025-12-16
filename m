From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: Make kernel builder a fixed-point helper
Date: Tue, 16 Dec 2025 16:24:30 +0000
Message-ID: <471118.r3583917334@nixpkgs.nixlore.dev>
In-Reply-To: <471118@nixpkgs.nixlore.dev>
References: <471118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471118#pullrequestreview-3583917334
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We need to get `<pkg>.overrideAttrs` ready before deprecating the custom overrider `override`. As you want to keep this PR zero-rebuilds, it requires subequent PRs to get `<pkg>.overrideAttrs` fixed, and we should keep the custom overrider in this PR.

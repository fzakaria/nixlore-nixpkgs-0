From: "l0r3v" <l0r3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cider-2: 3.1.8 -> 4.0.0
Date: Sun, 14 Jun 2026 12:01:12 +0000
Message-ID: <531286.r4492876063@nixpkgs.nixlore.dev>
In-Reply-To: <531286@nixpkgs.nixlore.dev>
References: <531286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531286#pullrequestreview-4492876063
X-GitHub-Login: l0r3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The app forces an update on first run, which makes the version effectively unpinnable. But this is a pre-existing issue, not introduced in this pr. The package builds and works. Maybe it's possible to skip the initial install page or force it to install a specific version. Anyway lgtm.

Reviewed-by: l0r3v <l0r3v@users.noreply.github.com>

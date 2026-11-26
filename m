From: "hello-smile6" <hello-smile6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix UMask for systemd units
Date: Thu, 26 Nov 2026 13:09:12 +0000
Message-ID: <593572.r6074675609@nixpkgs.nixlore.dev>
In-Reply-To: <593572@nixpkgs.nixlore.dev>
References: <593572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593572#pullrequestreview-6074675609
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A review of `grep -iR --regexp 'UMask = ' .` did not show any missed umask lines.

Reviewed-by: hello-smile6 <hello-smile6@users.noreply.github.com>

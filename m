From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: don't assume `modprobe` is in the PATH
Date: Tue, 24 Feb 2026 10:21:01 +0000
Message-ID: <493454.r3846599655@nixpkgs.nixlore.dev>
In-Reply-To: <493454@nixpkgs.nixlore.dev>
References: <493454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493454#pullrequestreview-3846599655
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I don't know if there are downsides to making this package depend on `kmod`.

It already does without this change, just impurely.

Reviewed-by: Qyriad <Qyriad@users.noreply.github.com>

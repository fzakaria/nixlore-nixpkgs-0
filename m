From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.gnumake-musl: fix build
Date: Sat, 06 Jun 2026 14:14:24 +0000
Message-ID: <528802.r4442864746@nixpkgs.nixlore.dev>
In-Reply-To: <528802@nixpkgs.nixlore.dev>
References: <528802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528802#pullrequestreview-4442864746
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, this should fix some flakiness. The long term fix for this will be to implement `utime` in mes-libc, eventually.

Reviewed-by: Gskartwii <Gskartwii@users.noreply.github.com>

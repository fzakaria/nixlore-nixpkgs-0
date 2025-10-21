From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bcachefs-6.18-rc2-1.31.11
Date: Tue, 21 Oct 2025 00:18:08 +0000
Message-ID: <453978.c3424210035@nixpkgs.nixlore.dev>
In-Reply-To: <453978@nixpkgs.nixlore.dev>
References: <453978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453978#issuecomment-3424210035
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bcachefs-tools currently doesn't support v6.18. For the bio_iov_iter_get_pages error, Kent currently has a [pull request open](https://lore.kernel.org/lkml/ov54jszhism7mbeu74vtyoysxnx3y3tsjbj5esszlrx3edq77s@j2vtyy45gsna/) upstream

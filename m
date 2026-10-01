From: "nielmin" <nielmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Thu, 01 Oct 2026 19:14:00 +0000
Message-ID: <569044.c5938706674@nixpkgs.nixlore.dev>
In-Reply-To: <569044@nixpkgs.nixlore.dev>
References: <569044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569044#issuecomment-5938706674
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ceph` failing to build also affects `samba4Full`, unless you set override `enableCephFS = false`.

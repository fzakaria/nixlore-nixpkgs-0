From: "djds" <djds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sat, 13 Sep 2025 16:55:47 +0000
Message-ID: <442652.c3288631414@nixpkgs.nixlore.dev>
In-Reply-To: <442652@nixpkgs.nixlore.dev>
References: <442652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442652#issuecomment-3288631414
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think 20.1.0 is a real release. The latest upstream ceph version is 19.2.3 https://docs.ceph.com/en/latest/releases/. That being said, I hit this too and totally agree that moving on from python 3.11 would be good. I started to troubleshoot this, but now I've hit a different error. If I get a working overlay, I'll post it.

From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Sun, 29 Mar 2026 01:33:23 +0000
Message-ID: <494583.c4149191901@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4149191901
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One rebase, and adding the Prometheus fix.

FYI: I've taken care of the linting and other checks in the upstream PR, so at the very least that one is passing all the tests (which aren't failing on *main*).
The manual approval for tracker account creation also went through so there's [an upstream issue for the PyO3 Python path](https://tracker.ceph.com/issues/75768) stuff too now.

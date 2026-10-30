From: "jane400" <jane400@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: hide selinux xattrs
Date: Fri, 30 Oct 2026 15:29:39 +0000
Message-ID: <580953.c6526555488@nixpkgs.nixlore.dev>
In-Reply-To: <580953@nixpkgs.nixlore.dev>
References: <580953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580953#issuecomment-6526555488
X-GitHub-Login: jane400
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't consider upstreaming as I didn't think it would work universally and should be vendored. Seems like someone already tried and got no reponse, should have looked there beforehand. https://salsa.debian.org/clint/fakeroot/-/merge_requests/38

> If this is only an issue inside those build functions then the flag would be preferred.

I can reproduce the issue with the given example in the MR. I would expect btrfs to run into similar issue.

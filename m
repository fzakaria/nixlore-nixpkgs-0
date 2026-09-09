From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rancher: make preloaded images detect derivation changes
Date: Wed, 09 Sep 2026 19:15:08 +0000
Message-ID: <552640.r5158775579@nixpkgs.nixlore.dev>
In-Reply-To: <552640@nixpkgs.nixlore.dev>
References: <552640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552640#pullrequestreview-5158775579
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you very much!

Users probably have to remove stale/dangling image symlinks after this lands, but IMO that is ok (links currently need to be cleaned up when images are removed as well).

Also, I have mixed feelings about the `image-upgrade` test. Testing is always good, but we need to take care that running all tests during version bumps remains manageable. We can think about removing/changing/merging the test in the future, afaict most other nixos modules also don't test whether resources are actually replaced during a rebuild. However, for me it's fine for now

Reviewed-by: rorosen <rorosen@users.noreply.github.com>

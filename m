From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `beets-minimal`
Date: Sun, 21 Sep 2025 15:11:32 +0000
Message-ID: <444652.c3316057358@nixpkgs.nixlore.dev>
In-Reply-To: <444652@nixpkgs.nixlore.dev>
References: <444652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444652#issuecomment-3316057358
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to me that the tests don't get either imagemagick or pillow, as these are the supported backends by artresizer
Error in artresizer: https://github.com/beetbox/beets/blob/master/beets/util/artresizer.py#L793
Backends: https://github.com/beetbox/beets/blob/master/beets/util/artresizer.py#L681

Maybe adding either of them to (native)CheckInputs fixes this

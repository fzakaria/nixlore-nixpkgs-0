From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-blosc2: fix heap buffer overflow in zfp compressors
Date: Sun, 22 Nov 2026 09:53:22 +0000
Message-ID: <591157.c7077435194@nixpkgs.nixlore.dev>
In-Reply-To: <591157@nixpkgs.nixlore.dev>
References: <591157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591157#issuecomment-7077435194
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome. I think it's fine to disable the test now we know the problem, along with a comment telling us to re-enable it once the upstream PR is merged. This would avoid rebuilds, and it wouldn't cause this to immediately fail with a patch-already-applied error when we bumped to a version that includes this patch.

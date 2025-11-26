From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: extra-utils (part of boot/stage-1) with xfs root partition
Date: Wed, 26 Nov 2025 17:39:25 +0000
Message-ID: <441269.c3582504868@nixpkgs.nixlore.dev>
In-Reply-To: <441269@nixpkgs.nixlore.dev>
References: <441269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441269#issuecomment-3582504868
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to go ahead and close this; the root cause is covered by NixOS/patchelf#622 and the unhelpful build log by PR #441915 (which could use a reviewer :wink:)

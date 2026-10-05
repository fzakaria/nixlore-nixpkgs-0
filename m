From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: disable tests on aarch64-linux
Date: Mon, 05 Oct 2026 16:52:43 +0000
Message-ID: <570538.c5999047886@nixpkgs.nixlore.dev>
In-Reply-To: <570538@nixpkgs.nixlore.dev>
References: <570538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570538#issuecomment-5999047886
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One failure all year doesn't qualify for "flakey" in my definition. I triggered a rebuild on nixos-unstable for the most recent commit and it completed successfully. I see no need to completely disable tests because of that one failure. Thanks, but closing.

@booxter in case you're interested in troubleshooting the failure, here's the failed run log https://gist.github.com/adamcstephens/4dce8e8643a821dd34821706a57af643

From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter335: fix android build
Date: Fri, 05 Sep 2025 00:23:39 +0000
Message-ID: <435027.c3256594438@nixpkgs.nixlore.dev>
In-Reply-To: <435027@nixpkgs.nixlore.dev>
References: <435027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435027#issuecomment-3256594438
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Hey, I'm testing this PR in CI (see run [here](https://github.com/limwa/nix-registry/actions/runs/17479576781/job/49647613325)) and it seems to be failing with an error related to the Kotlin daemon when building an APK.~~

I'll try to look into this later, but thought I'd let you know!

EDIT: it appears that building an APK is somewhat flaky in GA, but the job ended up passing after another try.

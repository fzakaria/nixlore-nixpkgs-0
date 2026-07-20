From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Mon, 20 Jul 2026 02:07:40 +0000
Message-ID: <513484.r4731719029@nixpkgs.nixlore.dev>
In-Reply-To: <513484@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#pullrequestreview-4731719029
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`staging-next` and `staging` finally got merged, the PR has been rebased on `master`

Other than the removal of `libfyaml` and the `BABL_PATH`/`GEGL_PATH` workarounds. This now has the addition of the workaround for the recent `ld64` hardening regression

From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blender: build with OpenShadingLanguage support; openimageio: build with python; openshadinglanguage: improve; openusd: improve
Date: Tue, 06 Jan 2026 04:14:36 +0000
Message-ID: <459786.r3629287344@nixpkgs.nixlore.dev>
In-Reply-To: <459786@nixpkgs.nixlore.dev>
References: <459786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459786#pullrequestreview-3629287344
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks!

- olive-editor was broken for a while on x86_64-linux (see https://hydra.nixos.org/build/318072876).
- OpenUSD ran into an OOM error on my build machine due to parallel builds. I’m not very eager to retry, since each OpenUSD build takes more than an hour.

Reviewed-by: yzx9 <yzx9@users.noreply.github.com>

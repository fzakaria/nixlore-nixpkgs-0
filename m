From: "mcuste" <mcuste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flytectl: modernize, bump, adopt
Date: Wed, 15 Jul 2026 16:39:24 +0000
Message-ID: <541717.c4983035880@nixpkgs.nixlore.dev>
In-Reply-To: <541717@nixpkgs.nixlore.dev>
References: <541717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541717#issuecomment-4983035880
X-GitHub-Login: mcuste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this, but I think there may be some confusion. [`v1.16.8` is a Flyte *platform* release](https://github.com/flyteorg/flyte/releases/tag/v1.16.8), not a `flytectl` release. Flyte is a monorepo whose components are versioned separately. The latest and last `flytectl` release is [flytectl/v0.9.8](https://github.com/flyteorg/flyte/releases/tag/flytectl%2Fv0.9.8). Although Flyte v2 no longer uses it, Flyte v1 users still rely on it. There is no [flytectl/v1.16.8 tag](https://github.com/flyteorg/flyte/releases/tag/flytectl%2Fv1.16.8), and the [flyte/v1.16.8](https://github.com/flyteorg/flyte/releases/tag/v1.16.8) only mentions flytectl but doesn't release a new version for it.

[Here](https://github.com/flyteorg/flyte/releases?q=flytectl&expanded=true) is the releases filtered by `flytectl` and you can see latest release was `v0.9.8`.

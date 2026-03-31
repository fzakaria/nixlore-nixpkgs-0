From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: support old CPUs for 2.4.0+
Date: Tue, 31 Mar 2026 09:24:08 +0000
Message-ID: <504426.c4161176082@nixpkgs.nixlore.dev>
In-Reply-To: <504426@nixpkgs.nixlore.dev>
References: <504426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504426#issuecomment-4161176082
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azban before we continue with this PR, could you check if you can avoid this PR and use branch `master`'s `numpy` with the environment variable `NPY_DISABLE_CPU_FEATURES`?

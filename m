From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Fri, 21 Nov 2025 16:51:37 +0000
Message-ID: <441161.c3563855785@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#issuecomment-3563855785
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xanderio: Could you maybe give that a second review.
I added now the VM test and documentation in the NixOS documentation which links to the test (which is itself a NixOS module for reuse). The test work although the podman-runner is pretty crazy big.
I tried to be as clean as possible in the python tests etc.

Still trying to fix the redirects.json, somehow is wrong...

:partying_face:

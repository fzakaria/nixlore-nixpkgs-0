From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-additional-guestagents: remove unused inputs
Date: Tue, 20 Jan 2026 05:44:01 +0000
Message-ID: <479581.c3771138089@nixpkgs.nixlore.dev>
In-Reply-To: <479581@nixpkgs.nixlore.dev>
References: <479581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479581#issuecomment-3771138089
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is related to 1.x or 2.x. That said, compared to the examples in the documentation, your case might require `--vm-type=qemu`.

- https://lima-vm.io/docs/config/multi-arch/
- https://github.com/lima-vm/lima/blob/v2.0.3/website/content/en/docs/config/multi-arch.md?plain=1#L24

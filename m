From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.numpy: fix build
Date: Tue, 06 Oct 2026 05:01:31 +0000
Message-ID: <536047.c6009677715@nixpkgs.nixlore.dev>
In-Reply-To: <536047@nixpkgs.nixlore.dev>
References: <536047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536047#issuecomment-6009677715
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

numpy 1.x still references that patch.  And now the condition somehow started to trigger, blocking eval: https://hydra.nixos.org/build/348101582/step/1/log/tail

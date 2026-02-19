From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: add Darwin to `badPlatforms` again
Date: Thu, 19 Feb 2026 12:30:41 +0000
Message-ID: <492078.c3926978622@nixpkgs.nixlore.dev>
In-Reply-To: <492078@nixpkgs.nixlore.dev>
References: <492078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492078#issuecomment-3926978622
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify for others, the issue is the consequent automatic enabling of wayland in other packages on darwin (and failing), e.g. https://hydra.nixos.org/build/321836593

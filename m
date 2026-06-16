From: "mediouni-m" <mediouni-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: v11.0.0 breaks linux-builder under darwin
Date: Tue, 16 Jun 2026 23:29:16 +0000
Message-ID: <528299.c4724487035@nixpkgs.nixlore.dev>
In-Reply-To: <528299@nixpkgs.nixlore.dev>
References: <528299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528299#issuecomment-4724487035
X-GitHub-Login: mediouni-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, multiple bugs are involved. 

https://github.com/NixOS/nixpkgs/issues/532038 corresponds to... this one
And the patch that was recommended to you is needed for master on top of that one (for what will become qemu 11.1)

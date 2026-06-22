From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_ga: init -> Alias to qemu:ga, dropping ~1700 requisites for QEMU guest agent
Date: Mon, 22 Jun 2026 11:31:58 +0000
Message-ID: <491484.c4767802177@nixpkgs.nixlore.dev>
In-Reply-To: <491484@nixpkgs.nixlore.dev>
References: <491484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491484#issuecomment-4767802177
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alias to qemu:ga

I don't see any alias.

I see value in building ga separately to the rest of QEMU, but in that case shouldn't we also stop building it as part of the main QEMU build, like we did when we separated out wayland-scanner from wayland?

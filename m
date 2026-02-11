From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev-hid-bpf: init at 2.2.0-20251121
Date: Wed, 11 Feb 2026 00:30:22 +0000
Message-ID: <466876.c3881482441@nixpkgs.nixlore.dev>
In-Reply-To: <466876@nixpkgs.nixlore.dev>
References: <466876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466876#issuecomment-3881482441
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should leave those FHS directories as is or remove all of them, and provide a directory for extra .bpf.o files at runtime in udev rules, in e.g. a NixOS module.

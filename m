From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev-hid-bpf: init at 2.2.0-20251121
Date: Tue, 10 Feb 2026 17:20:38 +0000
Message-ID: <466876.c3879569539@nixpkgs.nixlore.dev>
In-Reply-To: <466876@nixpkgs.nixlore.dev>
References: <466876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466876#issuecomment-3879569539
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dramforever 

Hi, I want to pick up and continue this PR, so I want to ask more about your comments.

> and the rest of the search dirs /usr/local/lib/firmware/hid/bpf, /usr/lib/firmware/hid/bpf, /lib/firmware/hid/bpf don't make sense on NixOS.

If these dirs doesnt make sense, which dir do you recommend to place these files? The repo has support for [changing firmware dir at build time](https://gitlab.freedesktop.org/libevdev/udev-hid-bpf/-/blob/main/build.rs#L47) so maybe this would be something pretty easy.

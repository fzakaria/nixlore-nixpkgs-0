From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: allow building without systemd
Date: Tue, 04 Aug 2026 15:16:55 +0000
Message-ID: <549158.c5181040682@nixpkgs.nixlore.dev>
In-Reply-To: <549158@nixpkgs.nixlore.dev>
References: <549158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549158#issuecomment-5181040682
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It currently refuses to evaluate on both `x86_64-freebsd` (broken directly) and `pkgsStatic` (depends on `libglvnd`). I'll try to overwrite the freebsd broken argument and see if it builds

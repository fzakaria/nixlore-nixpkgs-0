From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.1.1_=E2=86=92_7.2.0?=
Date: Tue, 24 Feb 2026 22:21:32 +0000
Message-ID: <484525.c3955072528@nixpkgs.nixlore.dev>
In-Reply-To: <484525@nixpkgs.nixlore.dev>
References: <484525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484525#issuecomment-3955072528
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not tried the backported changes, my experience **was** that:
 - kernel == 6.18.4, ROCm 7.1.1 => GPU Hangs, screen output corruptions.
 - kernel == 6.18.6, ROCm 7.1.1 => llama.cpp would not launch.

With the overlay I can run both kernels without hangs so far. I did not do any extensive testing, but I can finally use Firefox (youtube) and llama.cpp at the same time.

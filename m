From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {intel-compute-runtime{,-legacy1},intel-graphics-compiler}: drop; opencl-clang: 15.0.1 -> 21.1.0
Date: Sun, 07 Sep 2025 21:28:50 +0000
Message-ID: <440272.c3264080550@nixpkgs.nixlore.dev>
In-Reply-To: <440272@nixpkgs.nixlore.dev>
References: <440272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440272#issuecomment-3264080550
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately rusticl also doesn't work for OpenVINO. Instead, it now just segfaults and we need time to report this upstream in hope of a fix.

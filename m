From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: processes hang after running elixir process
Date: Thu, 18 Sep 2025 06:02:59 +0000
Message-ID: <443950.c3305547029@nixpkgs.nixlore.dev>
In-Reply-To: <443950@nixpkgs.nixlore.dev>
References: <443950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443950#issuecomment-3305547029
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had this crazy thought it might be related to `system76-thelio-io.ko` (see #436521; I made a change to get it to compile on 25.05), so I will try and reproduce it without the system76 kernels before trying a different kernel version.

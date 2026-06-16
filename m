From: "papalouf" <papalouf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_Anytype_0.54.11_=E2=86=92_0.55.4?=
Date: Tue, 16 Jun 2026 15:10:55 +0000
Message-ID: <518740.c4720299550@nixpkgs.nixlore.dev>
In-Reply-To: <518740@nixpkgs.nixlore.dev>
References: <518740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518740#issuecomment-4720299550
X-GitHub-Login: papalouf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having 16G in my current laptop , it seems unlikely the root cause. 
I remade a test (using command `nixos-rebuild switch --upgrade` with the pkgs.anytpe line uncommented), with no other app opened and just a second terminal opened with btop to monitor the CPU and RAM Usage. 
CPU maxed out at some moments but without any visible struggle, RAM usage peaked between 6 and 7 GB, not swapping. 

Maybe a default config on build side that can't use more ram ?

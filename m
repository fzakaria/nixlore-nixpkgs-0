From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.14.1 -> 0.15.1
Date: Sun, 07 Sep 2025 10:42:49 +0000
Message-ID: <435835.c3263682565@nixpkgs.nixlore.dev>
In-Reply-To: <435835@nixpkgs.nixlore.dev>
References: <435835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435835#issuecomment-3263682565
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we need to set `meta.broken = stdenv.hostPlatform.system == "x86_64-darwin"`.

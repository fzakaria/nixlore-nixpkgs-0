From: "exil0867" <exil0867@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: antigravity-fhs
Date: Sat, 21 Feb 2026 20:34:32 +0000
Message-ID: <492621.c3939414161@nixpkgs.nixlore.dev>
In-Reply-To: <492621@nixpkgs.nixlore.dev>
References: <492621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492621#issuecomment-3939414161
X-GitHub-Login: exil0867
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange issue but the fix is reducing the MTU size, this command fixes it: `sudo ip link set dev enp5s0 mtu 1422`.

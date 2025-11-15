From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hid-ite8291r3: unstable-2022-06-01 -> 0-unstable-2025-06-27
Date: Sat, 15 Nov 2025 14:01:47 +0000
Message-ID: <461910.c3536515244@nixpkgs.nixlore.dev>
In-Reply-To: <461910@nixpkgs.nixlore.dev>
References: <461910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461910#issuecomment-3536515244
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in #461621, this fixes builds for kernels >= 6.15, due to [this commit](https://github.com/pobrn/hid-ite8291r3/commit/961702de7d80609a2a21567e44dd2fe860b96c87). It was broken in hydra such as in https://hydra.nixos.org/build/313180492

Edit: also, [this commit](https://github.com/pobrn/hid-ite8291r3/commit/970c199b5615eb3f4d8c162ca4d60fb23729b8e1) adds the KVER make variable but is only used for determining the KDIR anyway.

ZHF: #457852

cc @Aleksanaa (thank you for your time!)

From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Hide vde switch log messages
Date: Wed, 15 Apr 2026 16:15:37 +0000
Message-ID: <509488.c4253659971@nixpkgs.nixlore.dev>
In-Reply-To: <509488@nixpkgs.nixlore.dev>
References: <509488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509488#issuecomment-4253659971
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are still getting the following messages:

## vlan setup

https://github.com/user-attachments/assets/b6233a0e-201d-487f-a2fb-be0fdfaf5a07

Here, it only makes sense to see the green message.

## vlan teardown

https://github.com/user-attachments/assets/75ec5120-9d9d-4854-9bfb-f75e808d98e8

here, it does not make sense to get the "kill vlan" message at all.

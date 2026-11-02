From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.lomiri-gallery-app: 3.1.1 -> 3.2.1
Date: Mon, 02 Nov 2026 20:05:23 +0000
Message-ID: <579357.c6587216437@nixpkgs.nixlore.dev>
In-Reply-To: <579357@nixpkgs.nixlore.dev>
References: <579357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579357#issuecomment-6587216437
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This borked `nixosTests.lomiri.desktop-appinteractions` actually, inter-app content transfer starts on a different page of this application now.

Timing out here:

https://github.com/NixOS/nixpkgs/blob/b83ec346f38cdfb28f96db49ad9000b324bae172/nixos/tests/lomiri.nix#L667-L668

Initial page is `Events` now, with [`Photos` being renamed to `Pictures`](https://gitlab.com/ubports/development/apps/lomiri-gallery-app/-/commit/da67cb67f92de28d644441d23a9e1593adf0ada7).

https://github.com/user-attachments/assets/50242694-68ef-49f3-a41c-18f7a09ec0fc
https://github.com/user-attachments/assets/1cf9b248-6ecd-4a07-a5ce-f83f66c7fcca

 Will adjust the test script & add it to `lomiri.lomiri-gallery-app.passthru.tests` I guess…

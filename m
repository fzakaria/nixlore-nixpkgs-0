From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: WebGL missing on latest release
Date: Fri, 27 Mar 2026 06:33:35 +0000
Message-ID: <503889.c4140517310@nixpkgs.nixlore.dev>
In-Reply-To: <503889@nixpkgs.nixlore.dev>
References: <503889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503889#issuecomment-4140517310
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello there, Librewolf introduced a new permission for allowing WebGL on a per-site basis in **148.0.2-2**. This permission doesn't work `nixpkgs` right now since I didn't update the build in **148.0.2-2** to include the new `.inc.browser` files that are needed for the WebGL translation strings so the permission is broken right now. This is fixed in #503270. You can also see  #502262 for more context.

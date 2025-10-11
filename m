From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coin3d: 4.0.5 -> 4.0.6
Date: Sat, 11 Oct 2025 20:53:09 +0000
Message-ID: <450722.c3393651637@nixpkgs.nixlore.dev>
In-Reply-To: <450722@nixpkgs.nixlore.dev>
References: <450722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450722#issuecomment-3393651637
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you want to open a new PR with that removed?

Can you push commits to r-ryantm? Or manually update coin3d in a seperate pr.

Also, i think remove `cmakeFlags = [ "-DCOIN_USE_CPACK=OFF" ];` is not mandatory.

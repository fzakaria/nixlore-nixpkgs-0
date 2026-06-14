From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wallos: init at 4.9.5
Date: Sun, 14 Jun 2026 00:37:48 +0000
Message-ID: <531454.rc3408816993@nixpkgs.nixlore.dev>
In-Reply-To: <531454.r4492217036@nixpkgs.nixlore.dev>
References: <531454@nixpkgs.nixlore.dev> <531454.r4492217036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531454#discussion_r3408816993
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wallos/sources.json b/pkgs/by-name/wa/wallos/sources.json

Hmm... I fail to see the usefulness of a separate sources file here. Generally they're used in cases where a different binary needs to be pulled per architecture, for example. Would it be possible to fold this into the main derivation and update with nix-update-script instead?

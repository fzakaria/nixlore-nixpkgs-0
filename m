From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] corretto: use same build flags as openjdk & update corretto11
Date: Mon, 02 Mar 2026 08:08:34 +0000
Message-ID: <495733.rc2871058095@nixpkgs.nixlore.dev>
In-Reply-To: <495733.patch.2b623d0085a5@nixpkgs.nixlore.dev>
References: <495733@nixpkgs.nixlore.dev> <495733.patch.2b623d0085a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495733#discussion_r2871058095
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix

https://github.com/user-attachments/assets/4a17a98b-7c53-4794-b25a-efac5ff9f47f

This is how the line looks like in [corretto11](https://github.com/corretto/corretto-11/blob/7fa317ddfcd164c71be3cac7d22c900d10bc5535/build.gradle#L90) and where our openjdk flags get prepended.

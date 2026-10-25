From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordcraft: 0.6.1 -> 0.9.0
Date: Sun, 25 Oct 2026 10:09:49 +0000
Message-ID: <575546.rc4370457833@nixpkgs.nixlore.dev>
In-Reply-To: <575546.patch.f30941c21949@nixpkgs.nixlore.dev>
References: <575546@nixpkgs.nixlore.dev> <575546.patch.f30941c21949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575546#discussion_r4370457833
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordcraft/package.nix b/pkgs/by-name/wo/wordcraft/package.nix

I think you can add these mime types

"application/vnd.ms-word.document.macroEnabled.12"
"application/vnd.openxmlformats-officedocument.wordprocessingml.template"
"application/vnd.ms-word.template.macroEnabled.12"
"application/msword"
"application/msword-template"

https://github.com/storytold/wordcraft/blob/v0.9.0/packaging/linux/ai.storyteller.wordcraft.desktop
same: https://github.com/storytold/wordcraft/blob/v0.10.0/packaging/linux/ai.storyteller.wordcraft.desktop

From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slang-server: init at 0.2.10
Date: Sun, 16 Aug 2026 19:05:37 +0000
Message-ID: <551676.rc3792591619@nixpkgs.nixlore.dev>
In-Reply-To: <551676.rc3792541521@nixpkgs.nixlore.dev>
References: <551676@nixpkgs.nixlore.dev> <551676.rc3792541521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551676#discussion_r3792591619
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slang-server/package.nix b/pkgs/by-name/sl/slang-server/package.nix

Yeah. I added a comment. But I can go a little more in depths here: It pulls in CTRE, reflectcpp and a custom fork of slang. Of these three, ctre is on nixpkg repo, but to get slang-server to use the nix version would require patching the cmake which I'm not confident in doing (or maintaining).

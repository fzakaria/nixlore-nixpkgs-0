From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: 4.1.1 -> 4.2.5
Date: Sat, 24 Jan 2026 14:21:41 +0000
Message-ID: <483293.rc2724213917@nixpkgs.nixlore.dev>
In-Reply-To: <483293.patch.be0bf5252e95@nixpkgs.nixlore.dev>
References: <483293@nixpkgs.nixlore.dev> <483293.patch.be0bf5252e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483293#discussion_r2724213917
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix

`gpu-screen-recorder` support was moved to an optional plugin in v`4.0.0`, maybe we should default to false or add a comment?

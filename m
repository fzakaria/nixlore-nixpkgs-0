From: "skirlez" <skirlez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undertalemodcli: init at 0.9.1.2
Date: Mon, 10 Aug 2026 23:44:31 +0000
Message-ID: <492872.rc3754264803@nixpkgs.nixlore.dev>
In-Reply-To: <492872.rc3754042101@nixpkgs.nixlore.dev>
References: <492872@nixpkgs.nixlore.dev> <492872.rc3754042101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492872#discussion_r3754264803
X-GitHub-Login: skirlez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undertalemodcli/package.nix b/pkgs/by-name/un/undertalemodcli/package.nix

I'm confused on the purpose for this since the CLI does not read the file, and the only code utilizing it (outside the library) is for the GUI (and I think the 7 characters are for the commit hash rather than name).

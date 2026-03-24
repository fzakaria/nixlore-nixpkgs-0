From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: compile pyc at build time
Date: Tue, 24 Mar 2026 00:13:59 +0000
Message-ID: <502666.rc2978303903@nixpkgs.nixlore.dev>
In-Reply-To: <502666.patch.207cdb9ef119@nixpkgs.nixlore.dev>
References: <502666@nixpkgs.nixlore.dev> <502666.patch.207cdb9ef119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502666#discussion_r2978303903
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-cloud-sdk/package.nix b/pkgs/by-name/go/google-cloud-sdk/package.nix

We can move `compileall` to after this section, or put in `postInstall`.

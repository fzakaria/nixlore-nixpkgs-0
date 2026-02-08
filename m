From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 08:01:41 +0000
Message-ID: <487045.rc2778856777@nixpkgs.nixlore.dev>
In-Reply-To: <487045.patch.e8c64222118d@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.patch.e8c64222118d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2778856777
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/millennium-64.nix b/pkgs/by-name/mi/millennium/millennium-64.nix

This is a bad idea, it should be possible to inject the right version via a cmake variable or something.

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] knot-resolver{,-manager}_6: init at 6.0.16 and nixos/knot-resolver: init
Date: Tue, 02 Dec 2025 20:47:10 +0000
Message-ID: <463467.c3603900065@nixpkgs.nixlore.dev>
In-Reply-To: <463467@nixpkgs.nixlore.dev>
References: <463467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463467#issuecomment-3603900065
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you prefer `fetchFromGitLab` to `fetchurl`, feel free to leave that.  I had vague memory that `fetchSubmodules` wasn't perfectly deterministic, but maybe that's wrong or outdated information.  I used `fetchFromGitLab` during development in order to test also untagged commits.

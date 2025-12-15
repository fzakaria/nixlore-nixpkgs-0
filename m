From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira: correct references from 'bboxtype' to 'carrois'
Date: Mon, 15 Dec 2025 22:50:56 +0000
Message-ID: <470694.rc2621113359@nixpkgs.nixlore.dev>
In-Reply-To: <470694.rc2617705055@nixpkgs.nixlore.dev>
References: <470694@nixpkgs.nixlore.dev> <470694.rc2617705055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470694#discussion_r2621113359
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fira-go/package.nix b/pkgs/by-name/fi/fira-go/package.nix

I just pushed to your branch: I had meant to mention a missing stripRoot, and one hash was missing an `=` at the end. And also I fixed some permissions errors. Diffs are https://github.com/NixOS/nixpkgs/compare/4b1c7dfd09bf467a16ef3cac230249575b06065c..47f51b8e8b0946a1ca48faf2248f1e930d6f90cd and https://github.com/NixOS/nixpkgs/compare/47f51b8e8b0946a1ca48faf2248f1e930d6f90cd..f8f771c167af22846abe817ac514337c20e3e465.

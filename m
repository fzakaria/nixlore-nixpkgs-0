From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: enable fetchTags
Date: Sun, 21 Dec 2025 17:46:12 +0000
Message-ID: <473003.rc2637989801@nixpkgs.nixlore.dev>
In-Reply-To: <473003.rc2637944051@nixpkgs.nixlore.dev>
References: <473003@nixpkgs.nixlore.dev> <473003.rc2637944051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473003#discussion_r2637989801
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shipwright/package.nix b/pkgs/by-name/sh/shipwright/package.nix

deepclone implies leavedotgit, which we do remove below. Adding fetchTags reverts to previous behavior. I'm having trouble with using git describe --tags in the new postCheckout.

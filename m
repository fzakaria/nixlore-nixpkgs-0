From: "snifexx" <snifexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hare: modified hook: added support for tools; hare-update: init at 0.26.0.0
Date: Tue, 30 Jun 2026 12:55:19 +0000
Message-ID: <536666.rc3498864226@nixpkgs.nixlore.dev>
In-Reply-To: <536666.rc3494682701@nixpkgs.nixlore.dev>
References: <536666@nixpkgs.nixlore.dev> <536666.rc3494682701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536666#discussion_r3498864226
X-GitHub-Login: snifexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/hare-tools.nix b/pkgs/top-level/hare-tools.nix

Ok, will put it in top-scope. Just for clarification, the reason I created a package set is:
- Because hare-third-party does
- Because I had plans to add other packages in the future, like [hare-template](https://sr.ht/~stacyharper/hare-template/) and though mimicking hare-third-party's structure was ideal

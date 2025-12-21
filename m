From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove remaining 'with [a-zA-Z]*lib;' from pkgs
Date: Sun, 21 Dec 2025 20:12:41 +0000
Message-ID: <473062.r3601951854@nixpkgs.nixlore.dev>
In-Reply-To: <473062@nixpkgs.nixlore.dev>
References: <473062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473062#pullrequestreview-3601951854
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few similar auto-generated files indicate it'd be worth it to look at that auto-generator upstream, if you ever want to end up implementing an automated check to prevent these `with xxx`.

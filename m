From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtualbox: 7.2.6 -> 7.2.8
Date: Wed, 29 Apr 2026 19:31:56 +0000
Message-ID: <512148.rc3163649561@nixpkgs.nixlore.dev>
In-Reply-To: <512148.rc3161344583@nixpkgs.nixlore.dev>
References: <512148@nixpkgs.nixlore.dev> <512148.rc3161344583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512148#discussion_r3163649561
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix

Done in https://github.com/NixOS/nixpkgs/pull/512148/commits/35f917effbe041fc458141518b14d07674939e30.

Used a separate variable so that everything could go into a single make invocation.

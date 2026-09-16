From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Wed, 16 Sep 2026 15:31:02 +0000
Message-ID: <563175.rc4027797620@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4026925694@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4026925694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4027797620
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix

Added it.

About darwin support, I was researching about it again, and I found out about [ATSApplicationFontsPath](https://developer.apple.com/documentation/bundleresources/information-property-list/atsapplicationfontspath), which should simpler, but I'll try it in another PR after we finish this one

From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Sun, 06 Dec 2026 02:09:09 +0000
Message-ID: <597441.rc4814588028@nixpkgs.nixlore.dev>
In-Reply-To: <597441.patch.d5a22992f29d@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.patch.d5a22992f29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4814588028
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
> @@ -39,6 +46,7 @@ in
>      # Hard timeout in seconds. Average run time is about 90 seconds.
>      timeout = 300;
>    };
> +  interactive.sshBackdoor.enable = true;

do we want to leave this enabled?

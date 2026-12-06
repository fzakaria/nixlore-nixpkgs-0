From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Sun, 06 Dec 2026 17:17:15 +0000
Message-ID: <597441.rc4817875591@nixpkgs.nixlore.dev>
In-Reply-To: <597441.rc4814588028@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.rc4814588028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4817875591
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
> @@ -39,6 +46,7 @@ in
>      # Hard timeout in seconds. Average run time is about 90 seconds.
>      timeout = 300;
>    };
> +  interactive.sshBackdoor.enable = true;

it's a bit :shrug:, it's enabled in the webserver test and doesn't really hurt, may debatably doesn't bring a benefit overall. I removed it here.

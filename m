From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] os-prober: 1.84 -> 1.85
Date: Wed, 02 Sep 2026 10:13:26 +0000
Message-ID: <554779.rc3913032053@nixpkgs.nixlore.dev>
In-Reply-To: <554779.rc3886757306@nixpkgs.nixlore.dev>
References: <554779@nixpkgs.nixlore.dev> <554779.rc3886757306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554779#discussion_r3913032053
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
> @@ -99,9 +99,11 @@ import ./make-test-python.nix (
>              desktop-file-utils
>              docbook5
>              docbook_xsl_ns
> +            hello

I would really like to keep this list a verbatim copy-paste of the installer test, for maintainability. Do you consider this suggestion blocking?

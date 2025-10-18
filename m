From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simplesamlphp: remove
Date: Sat, 18 Oct 2025 07:00:26 +0000
Message-ID: <452965.rc2441722314@nixpkgs.nixlore.dev>
In-Reply-To: <452965.patch.a1c24d0868d5@nixpkgs.nixlore.dev>
References: <452965@nixpkgs.nixlore.dev> <452965.patch.a1c24d0868d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452965#discussion_r2441722314
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
> @@ -824,12 +824,6 @@
> [...]
>      "index.html#module-services-glance-quickstart"
>    ],
> -  "module-services-filesender": [
> -    "index.html#module-services-filesender"
> -  ],
> -  "module-services-filesender-quickstart": [
> -    "index.html#module-services-filesender-quickstart"
> -  ],

We shouldn't be removing anchors here outright. These should point to some release notes explaining why it was removed.

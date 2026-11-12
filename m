From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.neondatabase_neon: init at 0.19.0-beta.0
Date: Thu, 12 Nov 2026 22:26:04 +0000
Message-ID: <587308.rc4557138758@nixpkgs.nixlore.dev>
In-Reply-To: <587308.patch.a028609644ff@nixpkgs.nixlore.dev>
References: <587308@nixpkgs.nixlore.dev> <587308.patch.a028609644ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587308#discussion_r4557138758
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -975,6 +975,15 @@
>      "spdx": "MPL-2.0",
>      "vendorHash": "sha256-8FrnSlwS6udoI8Yjdq2+AshsDqYMUPSJhMGlm6YQrTI="
>    },
> +  "neondatabase_neon": {

Isn't sorted, please move above `newrelic_newrelic`.

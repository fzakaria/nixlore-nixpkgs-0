From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "ci: update pinned"
Date: Sat, 04 Apr 2026 15:28:19 +0000
Message-ID: <506437.rc3035701470@nixpkgs.nixlore.dev>
In-Reply-To: <506437.rc3035103557@nixpkgs.nixlore.dev>
References: <506437@nixpkgs.nixlore.dev> <506437.rc3035103557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506437#discussion_r3035701470
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/zizmor.yml b/.github/zizmor.yml
> @@ -10,3 +10,5 @@
>  rules:
>    dangerous-triggers:
>      disable: true
> +  secrets-outside-env:
> +    disable: true

Yes, and that we shouldn't/can't stop violating: be5b19720df81062ab4b5c80e1ed558848a85954

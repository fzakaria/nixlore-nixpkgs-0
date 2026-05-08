From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: rework premium
Date: Fri, 08 May 2026 19:05:29 +0000
Message-ID: <518110.rc3210770552@nixpkgs.nixlore.dev>
In-Reply-To: <518110.rc3210737771@nixpkgs.nixlore.dev>
References: <518110@nixpkgs.nixlore.dev> <518110.rc3210737771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518110#discussion_r3210770552
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/dev_agw_public_key b/pkgs/by-name/am/amnezia-vpn/dev_agw_public_key

Because `PROD_S3_ENDPOINT` and `DEV_S3_ENDPOINT` are broken. Also, I don't think it's a good idea to rely solely on a leak from a single commit that has already been removed from `master`.

From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.9.1 -> 2.10.0
Date: Fri, 25 Sep 2026 20:30:42 +0000
Message-ID: <566932.rc4108384123@nixpkgs.nixlore.dev>
In-Reply-To: <566932.patch.0d2e39cbaf94@nixpkgs.nixlore.dev>
References: <566932@nixpkgs.nixlore.dev> <566932.patch.0d2e39cbaf94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566932#discussion_r4108384123
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.json.patch b/pkgs/by-name/au/aurral/package.json.patch
> @@ -7,7 +7,7 @@ index 5e1328e5..0f289597 100644
>     "private": true,
>     "type": "module",
>  -  "engines": {
> --    "node": "22.23.x"
> +-    "node": "26.8.x"

(curious) Should we _relax_ the requirement instead of _removing_ it? (use `"node": "26.x"`)

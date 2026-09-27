From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.9.1 -> 2.10.0
Date: Sun, 27 Sep 2026 17:28:11 +0000
Message-ID: <566932.rc4116261981@nixpkgs.nixlore.dev>
In-Reply-To: <566932.rc4108384123@nixpkgs.nixlore.dev>
References: <566932@nixpkgs.nixlore.dev> <566932.rc4108384123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566932#discussion_r4116261981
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

Not sure what you tried but

```json
  "engines": {
    "node": "26.x"
  },
```

works for me. Please share the diff and log you see.

From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik: update and revamp module
Date: Sun, 16 Aug 2026 05:07:26 +0000
Message-ID: <553100.rc3790992459@nixpkgs.nixlore.dev>
In-Reply-To: <553100.rc3790866255@nixpkgs.nixlore.dev>
References: <553100@nixpkgs.nixlore.dev> <553100.rc3790866255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553100#discussion_r3790992459
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
> @@ -2926,4 +2944,4 @@
>    "sec-release-13.10": [
>      "release-notes.html#sec-release-13.10"
>    ]
> -}
> +}

There's a newline at the end of the redirects file. When saving, your editor rules must've removed that newline, which is what shows up in the diff.

Tangentially, I'd recommend turning that off. Newlines at the end of files is standard.

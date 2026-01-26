From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update Rocq documentation
Date: Mon, 26 Jan 2026 02:12:52 +0000
Message-ID: <480647.rc2726168470@nixpkgs.nixlore.dev>
In-Reply-To: <480647.patch.9ad70fb60d06@nixpkgs.nixlore.dev>
References: <480647@nixpkgs.nixlore.dev> <480647.patch.9ad70fb60d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480647#discussion_r2726168470
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -2933,26 +2933,27 @@
>    "sec-chicken-override-scope": [
>      "index.html#sec-chicken-override-scope"
>    ],
> -  "sec-language-coq": [
> -    "index.html#sec-language-coq"
> +  "sec-language-rocq": [
> +    "index.html#sec-language-rocq"
>    ],

Please retain the old identifiers as redirects to the new ones.
```suggestion
  "sec-language-rocq": [
    "index.html#sec-language-rocq",
    "index.html#sec-language-coq"
  ],
```

and so on.

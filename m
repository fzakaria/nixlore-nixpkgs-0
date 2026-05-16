From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script: update npm versions
Date: Sat, 16 May 2026 03:12:26 +0000
Message-ID: <520661.rc3251914024@nixpkgs.nixlore.dev>
In-Reply-To: <520661.patch.8a89d7a286f8@nixpkgs.nixlore.dev>
References: <520661@nixpkgs.nixlore.dev> <520661.patch.8a89d7a286f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520661#discussion_r3251914024
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/package.json b/ci/github-script/package.json
> @@ -7,9 +7,9 @@
>      "`.github/workflows/bot.yml`."
>    ],
>    "dependencies": {
> -    "@actions/artifact": "5.0.3",
> +    "@actions/artifact": "6.2.1",
>      "@actions/core": "1.11.1",
> -    "@actions/github": "6.0.1",
> +    "@actions/github": "9.1.1",

Upstream github-script currently has:
```json
    "@actions/core": "^1.10.1",
    "@actions/github": "^9.0.0",
```
https://github.com/actions/github-script/blob/3a2844b7e9c422d3c10d287c895573f7108da1b3/package.json#L46-L48


With the actual locked versions being:
```json
    "node_modules/@actions/core": {
      "version": "1.10.1",
```
```json
    "node_modules/@actions/github": {
      "version": "9.1.0",
```

https://github.com/actions/github-script/blob/3a2844b7e9c422d3c10d287c895573f7108da1b3/package-lock.json#L50-L81

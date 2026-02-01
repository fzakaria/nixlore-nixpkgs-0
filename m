From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ci: typecheck github-script code
Date: Sun, 01 Feb 2026 15:14:50 +0000
Message-ID: <485846.rc2751360975@nixpkgs.nixlore.dev>
In-Reply-To: <485846.patch.5b95c48771e3@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev> <485846.patch.5b95c48771e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846#discussion_r2751360975
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/jsconfig.json b/ci/github-script/jsconfig.json
> @@ -0,0 +1,16 @@
> +{
> +  "compilerOptions": {
> +    "checkJs": true,
> +    "allowJs": true,
> +    "noEmit": true,
> +    "target": "ES2024",
> +    "lib": ["ESNext"],

Per https://github.com/tsconfig/bases/blob/main/bases/node24.json:

```suggestion
    "lib": [
      "es2024",
      "ESNext.Array",
      "ESNext.Collection",
      "ESNext.Error",
      "ESNext.Iterator",
      "ESNext.Promise"
    ],
```

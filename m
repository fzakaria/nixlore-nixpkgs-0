From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] generate-answer-file: init at 2.2
Date: Wed, 11 Feb 2026 17:19:26 +0000
Message-ID: <489390.rc2794518728@nixpkgs.nixlore.dev>
In-Reply-To: <489390.patch.751b46f7513c@nixpkgs.nixlore.dev>
References: <489390@nixpkgs.nixlore.dev> <489390.patch.751b46f7513c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489390#discussion_r2794518728
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/generate-answer-file/package.nix b/pkgs/by-name/ge/generate-answer-file/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +buildDotnetModule (finalAttrs: {
> +  pname = "generate-answer-file";
> +  version = "2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "SvenGroot";
> +    repo = "GenerateAnswerFile";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
I missed this one
`rev` is for commit, `tag` is for releases

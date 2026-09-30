From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: indicate how to join nixos/nixpkgs-maintainers
Date: Wed, 30 Sep 2026 22:21:48 +0000
Message-ID: <519945.rc4149898976@nixpkgs.nixlore.dev>
In-Reply-To: <519945.patch.470629541d71@nixpkgs.nixlore.dev>
References: <519945@nixpkgs.nixlore.dev> <519945.patch.470629541d71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519945#discussion_r4149898976
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -61,7 +61,7 @@ function runChecklist({
>  
>    if (user) {
>      checklist[
> -      `${user.login} is a member of [@NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers).`
> +      `${user.login} is a member of [@NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers) (_see [how to join](https://github.com/NixOS/rfc39-record/blob/main/README.md#requesting-a-new-invitation)_).`

Should the link text reflect the linked heading:

```suggestion
      `${user.login} is a member of [@NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers) (_see [requesting a new invitation](https://github.com/NixOS/rfc39-record/blob/main/README.md#requesting-a-new-invitation)_).`
```

?

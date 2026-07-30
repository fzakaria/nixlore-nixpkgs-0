From: "untio11" <untio11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pulumi:_3.253.0_=E2=86=92_3.255.0?=
Date: Thu, 30 Jul 2026 05:47:26 +0000
Message-ID: <547072.rc3680307617@nixpkgs.nixlore.dev>
In-Reply-To: <547072.patch.60af959ae6c0@nixpkgs.nixlore.dev>
References: <547072@nixpkgs.nixlore.dev> <547072.patch.60af959ae6c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547072#discussion_r3680307617
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -653,6 +653,17 @@ with lib.maintainers;
> [...]
> +  pulumi = {
> +    scope = "Maintains the Pulumi IaC tool and its language-specific SDKs";
> +    shortName = "Pulumi";
> +    members = [
> +      nicoo
> +      tie
> +      untio11
> +      veehaitch

Considering veehaitch's response to [tie's comment](https://github.com/NixOS/nixpkgs/pull/394166#issuecomment-3342979193):
```suggestion
```

Also considering tie didn't really respond to my review request on [#536699](https://github.com/NixOS/nixpkgs/pull/536699#issuecomment-4862663274) the question is whether he wants to stay a maintainer here too.

@tie, do you want to stay a maintainer on the Pulumi packages? Otherwise I think it makes more sense to remove you from this list.

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: default to dynamic renewal days
Date: Tue, 20 Jan 2026 13:10:34 +0000
Message-ID: <479209.rc2708296132@nixpkgs.nixlore.dev>
In-Reply-To: <479209.patch.633ede5af6e0@nixpkgs.nixlore.dev>
References: <479209@nixpkgs.nixlore.dev> <479209.patch.633ede5af6e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479209#discussion_r2708296132
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -97,6 +97,15 @@ of pulling the upstream container image from Docker Hub. If you want the old beh
> 
> +- `security.acme` now defaults to a dynamic renewal duration, if
> +  [security.acme.defaults.validMinDays](#opt-security.acme.defaults.validMinDays)
> +  remains unset. This accomodates certificates with different ACME profile:
> +    - For certificates with a total vality at or above 10 days renewal will happen

```suggestion
    - For certificates with a total validity at or above 10 days renewal will happen
```

From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing: 4.4.10 -> 4.5.6
Date: Wed, 30 Sep 2026 18:51:52 +0000
Message-ID: <554159.rc4148181228@nixpkgs.nixlore.dev>
In-Reply-To: <554159.rc4117044448@nixpkgs.nixlore.dev>
References: <554159@nixpkgs.nixlore.dev> <554159.rc4117044448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554159#discussion_r4148181228
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/deps.json b/pkgs/by-name/pr/processing/deps.json
> @@ -708,306 +1031,447 @@
> [...]
> -  "org/jetbrains/compose/components#components-ui-tooling-preview/1.7.1": {
> -   "module": "sha256-Sg+r3l9nuNBt2ROhFO5dTIPwMiGo/rqDdmK0AmhoLKM=",
> -   "pom": "sha256-OGru3f/uG6BKQFFYry7IzU37j6tjnTZ2/387e+jv5ds="
> -  },
> -  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.7.1": {
> -   "pom": "sha256-j3b7Tvcsgj83U5A82QyLVRkeYtZJOddu9VFLtbIzz5U="
> -  },
> -  "org/jetbrains/compose/desktop#desktop-jvm-linux-arm64/1.7.1": {

Thanks, was just waiting for my build under qemu to finish before pushing that.

I'll make sure to build and test on aarch64 in the future. Gotta set up a Raspberry Pi or something.

Do you know of a better way to update deps.json other than running `mitmCache.update` on one arch and then manually adding the deps for the other arch?

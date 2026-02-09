From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Mon, 09 Feb 2026 14:34:27 +0000
Message-ID: <466611.rc2782984755@nixpkgs.nixlore.dev>
In-Reply-To: <466611.rc2754867192@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev> <466611.rc2754867192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#discussion_r2782984755
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/fix-permissions.patch b/pkgs/by-name/pr/processing/fix-permissions.patch
> @@ -0,0 +1,24 @@
> +diff --git a/app/build.gradle.kts b/app/build.gradle.kts

nixpkgs pins package versions, so it still builds processing 4.4.10. We can trivially update in a follow-up once my PR is merged though. (That being said, dropping the patch from nixpkgs also requires upstream/you to ship the PR in a release, which I think hasn't happened yet?)

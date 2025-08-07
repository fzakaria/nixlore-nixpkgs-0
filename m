From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] scikit-build-core: Add setup hook to handle cmake flags
Date: Thu, 07 Aug 2025 23:36:29 +0000
Message-ID: <431701.rc2261645064@nixpkgs.nixlore.dev>
In-Reply-To: <431701.patch.5c1643066dd6@nixpkgs.nixlore.dev>
References: <431701@nixpkgs.nixlore.dev> <431701.patch.5c1643066dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431701#discussion_r2261645064
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-build-core/append-cmakeFlags.sh b/pkgs/development/python-modules/scikit-build-core/append-cmakeFlags.sh
> @@ -0,0 +1,18 @@
> +scikitBuildFlagsHook() {
> +  OLD_IFS="$IFS"
> +  IFS=';'

can we use local IFS, otherwise LGTM.

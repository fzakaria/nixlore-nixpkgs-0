From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Tue, 10 Mar 2026 07:18:48 +0000
Message-ID: <494583.rc2909827664@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc2907510465@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc2907510465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r2909827664
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/python-env.nix b/pkgs/by-name/ce/ceph/python-env.nix
> @@ -0,0 +1,50 @@
> +{
> +  ceph-python,
> +  ceph-python-common,
> +}:
> +
> +# TODO: split this off in build and runtime environment

This *TODO* has been there forever, I am unsure about addressing it as part of this PR and would opt not to.
Since there are several other PRs which have useful changes one of them may already be addressing them.

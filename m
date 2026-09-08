From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker-{buildx,compose,gc,sbom}: move to by-name
Date: Tue, 08 Sep 2026 16:21:25 +0000
Message-ID: <561309.rc3960025955@nixpkgs.nixlore.dev>
In-Reply-To: <561309.rc3960009950@nixpkgs.nixlore.dev>
References: <561309@nixpkgs.nixlore.dev> <561309.rc3960009950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561309#discussion_r3960025955
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-compose/cli-system-plugin-dir-from-env.patch b/pkgs/by-name/do/docker-compose/cli-system-plugin-dir-from-env.patch
> @@ -0,0 +1,31 @@
> +diff --git a/cli-plugins/manager/manager_unix.go b/cli-plugins/manager/manager_unix.go

No, it's an exact copy of the same file in pkgs/applications/virtualization/docker/

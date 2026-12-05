From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: build from source instead of .jar files
Date: Sat, 05 Dec 2026 04:59:12 +0000
Message-ID: <596297.rc4809194788@nixpkgs.nixlore.dev>
In-Reply-To: <596297.rc4806233114@nixpkgs.nixlore.dev>
References: <596297@nixpkgs.nixlore.dev> <596297.rc4806233114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596297#discussion_r4809194788
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/josm/fix-build-details.diff b/pkgs/by-name/jo/josm/fix-build-details.diff
> @@ -0,0 +1,32 @@
> [...]
> +-Revision: ${version.entry.commit.revision}
> +-Build-Date: ${build.tstamp}
> +-</echo>
> +-        <echo unless:set="releasebuild" file="${resources.dir}/REVISION" append="true">
> +-        Is-Local-Build: true
> ++Revision: INSERT_VERSION_HERE
> ++Build-Date: INSERT_TIMESTAMP_HERE
> ++Build-Name: NIXPKGS

Usually we set it to 1980 for Java programs, you can grep the repo for examples.

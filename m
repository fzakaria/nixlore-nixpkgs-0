From: "cfinn68916" <cfinn68916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: build from source instead of .jar files
Date: Sat, 05 Dec 2026 02:20:39 +0000
Message-ID: <596297.rc4808460250@nixpkgs.nixlore.dev>
In-Reply-To: <596297.rc4806233114@nixpkgs.nixlore.dev>
References: <596297@nixpkgs.nixlore.dev> <596297.rc4806233114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596297#discussion_r4808460250
X-GitHub-Login: cfinn68916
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

Fixed! What should I set the build date to? It's currently a hardcoded number, but I assume it would be more appropriate to set it to something like the last commit time.

From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _7zz: speculatively try unpacking any file
Date: Fri, 25 Sep 2026 16:14:28 +0000
Message-ID: <566897.c5835626025@nixpkgs.nixlore.dev>
In-Reply-To: <566897@nixpkgs.nixlore.dev>
References: <566897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566897#issuecomment-5835626025
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I selected ten random packages to rebuild since I do not want to rebuild 200 packages right now. `nom build -f. kdePackages.bomber dbgate kdePackages.kdiamond postfixadmin kdePackages.kblocks php84Packages.php-parallel-lint php83Extensions.pdo_oci phpExtensions.oci8 airbuddy civicrm`

~~fails because unpacking compressed tarballs only decompresses it, leaving a tarball~~ edit: fixed

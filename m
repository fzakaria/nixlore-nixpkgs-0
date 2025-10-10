From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rubyPackages_3_3.nokogiri
Date: Fri, 10 Oct 2025 00:03:38 +0000
Message-ID: <449970.c3387825029@nixpkgs.nixlore.dev>
In-Reply-To: <449970@nixpkgs.nixlore.dev>
References: <449970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449970#issuecomment-3387825029
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I bisected it to:
```
cabe58b6d6921a523307426616f6cd5c94d65079 is the first bad commit
commit cabe58b6d6921a523307426616f6cd5c94d65079
Author: Tristan Ross <tristan.ross@midstall.com>
Date:   Fri May 16 15:08:18 2025 -0700

    llvmPackages: llvmPackages_19 -> llvmPackages_21

 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
```

From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sbcl.withPackages: error from all standard methods to change ASDF search path
Date: Thu, 11 Sep 2025 05:39:18 +0000
Message-ID: <441912.c3277971671@nixpkgs.nixlore.dev>
In-Reply-To: <441912@nixpkgs.nixlore.dev>
References: <441912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441912#issuecomment-3277971671
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, when I define development shells for my code, I just add the current directory to `$CL_SOURCE_REGISTRY` before launching (this seems to work).

```
export CL_SOURCE_REGISTRY="$(realpath "$(dirname "$0")"):$PWD${CL_SOURCE_REGISTRY:+:}$CL_SOURCE_REGISTRY"

```

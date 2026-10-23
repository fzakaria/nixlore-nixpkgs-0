From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.harlequin-postgres: 1.3.1 -> 1.6.0
Date: Fri, 23 Oct 2026 04:02:53 +0000
Message-ID: <559033.c6357077102@nixpkgs.nixlore.dev>
In-Reply-To: <559033@nixpkgs.nixlore.dev>
References: <559033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559033#issuecomment-6357077102
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like harlequin build is failing on OSX because of missing home in the sandbox when running the tests.  
I think just adding `writableTmpDirAsHomeHook` in the `nativeInstallCheckInputs` of harlequin should work.

From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keymapp: segfault in ld-linux at startup on nixos-unstable (works on 3e2cf88)
Date: Thu, 29 Oct 2026 06:16:51 +0000
Message-ID: <578860.c6489475825@nixpkgs.nixlore.dev>
In-Reply-To: <578860@nixpkgs.nixlore.dev>
References: <578860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578860#issuecomment-6489475825
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I am assuming that https://github.com/NixOS/nixpkgs/issues/577387 is the root cause. I'll try to check in the evening, but I assume a match according to nicolasauers linked code change. 
And I I read correctly, there are attempts in fixing that on staging-next. But I'll try to prepare an intermediate fix also in the evening by pinning patchelf to the previous version in the package

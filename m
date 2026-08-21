From: "Martin1887" <Martin1887@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak: 1.16.6 -> 1.16.7
Date: Fri, 21 Aug 2026 08:11:39 +0000
Message-ID: <552987.c5367191672@nixpkgs.nixlore.dev>
In-Reply-To: <552987@nixpkgs.nixlore.dev>
References: <552987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552987#issuecomment-5367191672
X-GitHub-Login: Martin1887
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not clear at all if the last vulnerabilities affect 1.16.6 version, but the security page says that all versions older than 1.18 branch are unmaintained:

https://github.com/flatpak/flatpak/security

Debian 13 and Ubuntu 26.04 are still in 1.16.6 according to repology.org, but maybe migrating in NixOS 26.05 to the (stable according to the flatpak repository) 1.18 branch is a better approach.

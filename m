From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helvum: drop
Date: Sat, 07 Mar 2026 17:59:34 +0000
Message-ID: <493796.c4017028470@nixpkgs.nixlore.dev>
In-Reply-To: <493796@nixpkgs.nixlore.dev>
References: <493796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493796#issuecomment-4017028470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> depends on the [vulnerable shlex 1.2.0](https://www.cve.org/CVERecord?id=CVE-2024-58266).

This is only a low severity CVE and from where should command injections come? From audio interface names? CVEs need to be assessed. Even a high or critical CVE in a package might only affect a part of it which is not even used or compiled by NixOS.

From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Sat, 09 Aug 2025 10:44:11 +0000
Message-ID: <429972.c3170593289@nixpkgs.nixlore.dev>
In-Reply-To: <429972@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#issuecomment-3170593289
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the iptables dependency from systemd. From 1e86f9ff33e272d39e9d571780240b50795ae8bf:

> Since https://github.com/systemd/systemd/pull/17026 (v248 in 2020),
systemd can use nftables without any new dependency!
>
> In 259, systemd plans to remove iptables suport altogether.

This doesn't change or remove the ability of users to use iptables elsewhere in their system. I.e. they can still use it in their scripted networking.

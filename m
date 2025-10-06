From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: make gc mark trace buffer configurable, disable by default
Date: Mon, 06 Oct 2025 13:34:55 +0000
Message-ID: <448201.rc2406352479@nixpkgs.nixlore.dev>
In-Reply-To: <448201.r3304693879@nixpkgs.nixlore.dev>
References: <448201@nixpkgs.nixlore.dev> <448201.r3304693879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448201#discussion_r2406352479
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -210,6 +208,8 @@
>  
>  - `netbox-manage` script created by the `netbox` module no longer uses `sudo -u netbox` internally. It can be run as root and will change it's user to `netbox` using `runuser`
>  
> +- `emacs` now disables the GC mark trace buffer by default. This improves GC performance by 5%, but can make GC issues harder to debug. This is configurable with `withGcMarkTrace`.

I think this release note should be added [here][1].

[1]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md#other-notable-changes-sec-nixpkgs-release-2511-notable-changes

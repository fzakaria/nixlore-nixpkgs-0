From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/matrix-authentication-service: fix extra config file loading
Date: Fri, 03 Jul 2026 16:37:10 +0000
Message-ID: <537261.c4878071714@nixpkgs.nixlore.dev>
In-Reply-To: <537261@nixpkgs.nixlore.dev>
References: <537261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537261#issuecomment-4878071714
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could argue that, nixos/systemd hardening prevents us from using the `_file` arguments directly.
 So adding an automatic process to use them as explained in the MAS documentation implies things that the end user should not have to care about.
And this can be described in parameters I this.

One downside is that extraConfig would not be substituted.

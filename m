From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Fri, 11 Sep 2026 19:19:17 +0000
Message-ID: <527821.r5182606945@nixpkgs.nixlore.dev>
In-Reply-To: <527821@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#pullrequestreview-5182606945
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this module code and packaging expression on a forgejo instance which got bombarded by requests. With this, and the same user agent filters used on hydra.nixos.org it again got to a manageable level. So I'd say this works overall.

Small improvements could be made, but IMHO this can be done in followup PRs and doesn't need to block the module itself from going in.

Reviewed-by: flokli <flokli@users.noreply.github.com>

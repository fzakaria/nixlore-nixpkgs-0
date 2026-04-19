From: "catuhana" <catuhana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pam: evaluation fails when AppArmor is enabled
Date: Sun, 19 Apr 2026 17:06:38 +0000
Message-ID: <511465.c4276397514@nixpkgs.nixlore.dev>
In-Reply-To: <511465@nixpkgs.nixlore.dev>
References: <511465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511465#issuecomment-4276397514
X-GitHub-Login: catuhana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try the patch in [#511465](https://github.com/NixOS/nixpkgs/issues/511465) and verify that you can still log in successfully?

Evaluation now succeeds and GDM login works as expected. May be unrelated but I got a log of `/etc/pam.d/gdm-fingerprint` symlink being removed.

From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rancher: add containerdConfigTemplateV3 option
Date: Thu, 29 Oct 2026 17:55:10 +0000
Message-ID: <566534.rc4415977387@nixpkgs.nixlore.dev>
In-Reply-To: <566534.patch.d54cfc6eafce@nixpkgs.nixlore.dev>
References: <566534@nixpkgs.nixlore.dev> <566534.patch.d54cfc6eafce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566534#discussion_r4415977387
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix

Maybe there should also be a warning telling people to switch to the v3 format? I don't use the option myself so I'm not sure whether it's something that we should eventually deprecate

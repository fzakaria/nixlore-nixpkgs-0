From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add dbus support
Date: Sat, 06 Dec 2025 22:40:45 +0000
Message-ID: <452735.r3548289013@nixpkgs.nixlore.dev>
In-Reply-To: <452735@nixpkgs.nixlore.dev>
References: <452735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452735#pullrequestreview-3548289013
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Few minor things, otherwise it looks good. Both the `libvirtd` and the new `libvirt-dbus` tests also pass locally.

About the test though, I feel like it could instead be a subtest in `libvirtd` as well - both for making sure that `libvirtd` updates don't break `libvirt-dbus`, and vice versa.

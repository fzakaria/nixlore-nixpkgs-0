From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.cross-web
Date: Fri, 30 Oct 2026 18:30:42 +0000
Message-ID: <581049.c6530522989@nixpkgs.nixlore.dev>
In-Reply-To: <581049@nixpkgs.nixlore.dev>
References: <581049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581049#issuecomment-6530522989
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hydra logs show that cross-web fails to build with 0.4.1 due to [a deprecation warning](https://hydra.nixos.org/build/351180703/step/1/log). As far as I can tell 0.7.0 from unstable is building just fine due to c59b05508fd90f47d74f53edef1216226201c3bf that explicitly addresses this warning. Maybe backporting just c59b05508fd90f47d74f53edef1216226201c3bf would be fine as a fix?

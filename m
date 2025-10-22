From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julec.hook: init
Date: Wed, 22 Oct 2025 13:58:41 +0000
Message-ID: <452762.rc2452204660@nixpkgs.nixlore.dev>
In-Reply-To: <452762.patch.155bcc68661d@nixpkgs.nixlore.dev>
References: <452762@nixpkgs.nixlore.dev> <452762.patch.155bcc68661d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452762#discussion_r2452204660
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/julec/test/hello-jule/src/_test.jule b/pkgs/by-name/ju/julec/test/hello-jule/src/_test.jule

This file uses tabs, and more strangely to me, two of them; is that the Jule style?

Consider making whatever changes you need to `.editorconfig` for that. Conversely, maybe this wanted to use two _spaces_ like Nix code does?

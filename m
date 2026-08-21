From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Fri, 21 Aug 2026 03:23:08 +0000
Message-ID: <550073.rc3827033891@nixpkgs.nixlore.dev>
In-Reply-To: <550073.rc3803500603@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev> <550073.rc3803500603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3827033891
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/hooks/mix-app-config-patch-hook.sh b/pkgs/development/beam-modules/hooks/mix-app-config-patch-hook.sh

in `bonfire-setup`, `config/current_flavour/assets/` points to `extensions/social/assets/` (when using `social` flavour), and `surface_form_helpers` cleans and generates into `config/current_flavour/assets/hooks/`, so maybe something could be done there, but I've not tried anything yet. Thanks for the idea.

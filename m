From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gobject-introspection: improve support for structuredAttrs
Date: Fri, 19 Dec 2025 17:35:47 +0000
Message-ID: <471930.rc2635817772@nixpkgs.nixlore.dev>
In-Reply-To: <471930.patch.b5406a66996e@nixpkgs.nixlore.dev>
References: <471930@nixpkgs.nixlore.dev> <471930.patch.b5406a66996e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471930#discussion_r2635817772
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch b/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch

Will these other environment variables be set? Perhaps these should be moved to the setup hook a well but not sure.

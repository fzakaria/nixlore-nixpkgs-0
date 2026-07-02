From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: 0.11.2 -> 0.12.0
Date: Thu, 02 Jul 2026 13:23:40 +0000
Message-ID: <537623.c4866205199@nixpkgs.nixlore.dev>
In-Reply-To: <537623@nixpkgs.nixlore.dev>
References: <537623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537623#issuecomment-4866205199
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant from the [upstream changelog](https://github.com/libjxl/libjxl/releases/tag/v0.12.0):

* The `jpegli` codebase has been removed as it is now maintained as a separate project at [google/jpegli](https://github.com/google/jpegli). (https://github.com/libjxl/libjxl/pull/4657)
  * FYI @leiserfg from https://github.com/NixOS/nixpkgs/pull/533572
* Dropped GIMP plugin (`libjxl-gimp-plugin`). (https://github.com/libjxl/libjxl/pull/4875)
  * Rationale is

    > Gimp3 has "native" plugin

    from https://github.com/libjxl/libjxl/issues/4638
    Since nixpkgs has Gimp3, I consider this a minor change not worth mentioning in nipxkgs release notes.

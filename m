From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Fri, 11 Sep 2026 17:38:19 +0000
Message-ID: <548689.c5638359675@nixpkgs.nixlore.dev>
In-Reply-To: <548689@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#issuecomment-5638359675
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in the commit message, the change to the INI format only serves to expose the INI section type. This is used in `appConfig`, which is an `attrsOf` of a `submodule` with freeform type being an INI section.

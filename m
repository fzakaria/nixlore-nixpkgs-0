From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: soup-init: Use libdl instead of gmodule in `soup2_is_loaded`
Date: Fri, 23 Jan 2026 15:22:21 +0000
Message-ID: <468891.c3790759966@nixpkgs.nixlore.dev>
In-Reply-To: <468891@nixpkgs.nixlore.dev>
References: <468891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468891#issuecomment-3790759966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want to apply that to libsoup_3 to make sure this is patched everywhere. The rebuild count there is not so much of interest for the fix.

Also there is a new guidance to reduce overrideAttrs in source to a minimum.

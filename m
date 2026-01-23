From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: soup-init: Use libdl instead of gmodule in `soup2_is_loaded`
Date: Fri, 23 Jan 2026 15:54:57 +0000
Message-ID: <468891.c3790928198@nixpkgs.nixlore.dev>
In-Reply-To: <468891@nixpkgs.nixlore.dev>
References: <468891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468891#issuecomment-3790928198
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also there is a new guidance to reduce overrideAttrs in source to a minimum.

Thank you for pointing me to [this](https://github.com/NixOS/nixpkgs/tree/bd431f06961cdcc83abe2f03d0ea1dd0a2f7c81c/pkgs#overrideattrs-and-overridepythonattrs)! The reasons given make a lot of sense. I'll keep it in mind in the future.

> We want to apply that to libsoup_3 to make sure this is patched everywhere. The rebuild count there is not so much of interest for the fix.

Very true. I was mostly scared as this is now my first PR targeting `staging`.

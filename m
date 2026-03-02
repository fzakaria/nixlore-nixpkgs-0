From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-hypr-nav: init at 0-unstable-2023-11-29
Date: Mon, 02 Mar 2026 18:06:20 +0000
Message-ID: <495896.r3877838927@nixpkgs.nixlore.dev>
In-Reply-To: <495896@nixpkgs.nixlore.dev>
References: <495896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495896#pullrequestreview-3877838927
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I'm not sure if `runtimeDeps` or `propagatedBuildInputs` is the correct field for the dependency, saw both used in other plugins. Went with former, as deps don't need to be available outside.

`runtimeDeps` is the right way, `propagatedBuildInputs` occurs only twice and should probably be changed to `runtimeDeps` (unless there is a reason why `propagatedBuildInputs` is used, and probably there is)

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>

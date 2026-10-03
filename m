From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: {fix build by disabling some warnings, remove superfluous installPhase}
Date: Sat, 03 Oct 2026 09:09:49 +0000
Message-ID: <569464.c5967561758@nixpkgs.nixlore.dev>
In-Reply-To: <569464@nixpkgs.nixlore.dev>
References: <569464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569464#issuecomment-5967561758
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or we disable just?
> 
> ```
> /build/source/src/database/sqlite3.c:36452:28: warning: 'strlen' reading 1 or more bytes from a region of size 0 [�]8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-stringop-overread�-Wstringop-overread�]8;;�]
> ```

sure, that's cleaner :+1:

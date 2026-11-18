From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsync: fix pkgsStatic build
Date: Wed, 18 Nov 2026 19:40:55 +0000
Message-ID: <586590.c6989513368@nixpkgs.nixlore.dev>
In-Reply-To: <586590@nixpkgs.nixlore.dev>
References: <586590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586590#issuecomment-6989513368
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat could you re-test aarch64-darwin, please? I replaced the locale patch with `unixtools.locale` in `nativeCheckInputs`, so the earlier test result no longer applies. Thanks!

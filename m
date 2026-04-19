From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin regressions from autoconf update on staging-next
Date: Sun, 19 Apr 2026 22:22:55 +0000
Message-ID: <511329.c4276947882@nixpkgs.nixlore.dev>
In-Reply-To: <511329@nixpkgs.nixlore.dev>
References: <511329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511329#issuecomment-4276947882
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `staging-next` the fix for libiconv is to set `am_cv_func_iconv_works` in the environment to `yes`. https://github.com/NixOS/nixpkgs/pull/511070 would address the problem, but it’s targeting `staging` do to causing a rebuild of ~everything.

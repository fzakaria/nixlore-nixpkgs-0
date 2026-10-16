From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Fri, 16 Oct 2026 17:13:37 +0000
Message-ID: <573955.c6220784007@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6220784007
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hello-world` is just a minimal CLI application that takes an arg & hands back that arg as `"Hello, $ARG"`. It was used to help debug one of the issues I found with the 0.101 release (as well as assert an end-to-end test in a manner that is similar to a little program I built). There isn’t any SQLite in `hello-world`, in tests something _does_ require it (no luck with `nativeCheckInputs = [ sqlite ]` so *maybe* related to `$FACTOR_LD_SO_CACHE`??)… as I think the tests were in the `alien.*` vocab.

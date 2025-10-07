From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add support for `libcxxhardeningfast` & `libcxxhardeningextensive` hardening flags
Date: Tue, 07 Oct 2025 22:33:52 +0000
Message-ID: <442945.c3378935868@nixpkgs.nixlore.dev>
In-Reply-To: <442945@nixpkgs.nixlore.dev>
References: <442945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442945#issuecomment-3378935868
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect those broke when pie got enabled at the toolchain level. Anyway, looks like you've just merged the pie flag's removal ;)

Yes, it's those failures that made me look more information... and voila, they disappear in a poof of excellence.

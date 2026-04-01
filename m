From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Wed, 01 Apr 2026 05:54:42 +0000
Message-ID: <503451.r4041815932@nixpkgs.nixlore.dev>
In-Reply-To: <503451@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#pullrequestreview-4041815932
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When you quote for bash variable expansion, it's better to do `"$foo"/bar` than `"$foo/bar"`.  Quoting the whole thing may introduce issues, since bash would try to interpret it as if the entire expression after `$` until the end quote as a variable name.

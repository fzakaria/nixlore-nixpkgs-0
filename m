From: "ratson" <ratson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] various: partially apply prefix/suffix/infix checks
Date: Thu, 30 Jul 2026 14:14:34 +0000
Message-ID: <543869.c5131949305@nixpkgs.nixlore.dev>
In-Reply-To: <543869@nixpkgs.nixlore.dev>
References: <543869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543869#issuecomment-5131949305
X-GitHub-Login: ratson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@llakala Should `replaceHyphens = lib.strings.replaceStrings [ "-" ] "_";` be `replaceHyphens = lib.strings.replaceStrings [ "-" ] [ "_" ];`?

Ref: https://github.com/NixOS/nixpkgs/pull/543869/changes#diff-41581652306b2b5b6b49b16cdfc5b9c2af42ee707e39c0cea002781e3b48ba25R85

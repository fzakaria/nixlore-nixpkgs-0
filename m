From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: additional CLI Flags, added license config
Date: Mon, 17 Aug 2026 10:32:54 +0000
Message-ID: <493135.c5314910815@nixpkgs.nixlore.dev>
In-Reply-To: <493135@nixpkgs.nixlore.dev>
References: <493135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493135#issuecomment-5314910815
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about updating the implementation so that if the user doesn’t pass
‘burpsuite.accept_license
= true;’, the build doesn't fail? Instead, it should just build without
‘--i-accept-the-license-agreement’ flag

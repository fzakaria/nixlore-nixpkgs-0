From: "miniBill" <miniBill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-test-rs: 3.0.1 -> 3.2.0
Date: Tue, 14 Jul 2026 09:01:04 +0000
Message-ID: <539075.c4967208297@nixpkgs.nixlore.dev>
In-Reply-To: <539075@nixpkgs.nixlore.dev>
References: <539075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539075#issuecomment-4967208297
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk yupp. It will grab the compiler version either from `elm.json` (if an application) or the compiler itself (if a package). In fact, this will probably also support 0.19.3 automatically, unless there are changes in the compiler that make it not work for us

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: celeste: Crashes when Trying to connect with WebDav when filling in the Name field
Date: Mon, 08 Sep 2025 05:50:38 +0000
Message-ID: <441036.c3264707395@nixpkgs.nixlore.dev>
In-Reply-To: <441036@nixpkgs.nixlore.dev>
References: <441036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441036#issuecomment-3264707395
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be fixed on master. Feel free to use `git bisect` to figure out which change fixed it so that change can be backported.

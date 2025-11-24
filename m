From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Mon, 24 Nov 2025 16:15:00 +0000
Message-ID: <464575.c3571599049@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-3571599049
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you provide a test case for this?  Also, `combinePackages` is only meant to work with dotnet packages.  Putting `openldap` in there is strange.

From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.libluv: fix build
Date: Sat, 18 Apr 2026 07:19:36 +0000
Message-ID: <510964.c4273110779@nixpkgs.nixlore.dev>
In-Reply-To: <510964@nixpkgs.nixlore.dev>
References: <510964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510964#issuecomment-4273110779
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that ofbord builds only `lua51Packages.libluv`, but not `lua51Packages.luv`. That's why a build failure wasn't caught in #500404. `lua51Packages.luv` has a test added to it too. Anybody knows why? How to make ofborg recognize that this package has `lua51Packages.luv` too?

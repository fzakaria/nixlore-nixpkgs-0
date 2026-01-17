From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openturns
Date: Sat, 17 Jan 2026 00:38:01 +0000
Message-ID: <480860.c3762380119@nixpkgs.nixlore.dev>
In-Reply-To: <480860@nixpkgs.nixlore.dev>
References: <480860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480860#issuecomment-3762380119
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notably, this results in a build failure for freecad, which depends on vtk, which in turn depends on openturns (this is how I discovered the issue).

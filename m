From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo: remove runtime references to cargo-bootstrap
Date: Thu, 16 Apr 2026 07:02:07 +0000
Message-ID: <510169.c4258030612@nixpkgs.nixlore.dev>
In-Reply-To: <510169@nixpkgs.nixlore.dev>
References: <510169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510169#issuecomment-4258030612
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added it to rustc as well and rebuilt. I haven't done any independent testing of the build product, but the only difference is `disallowedReferences` so nothing should be different besides the outPath.

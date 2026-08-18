From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curlMinimal: disable some optional dependencies
Date: Tue, 18 Aug 2026 17:38:19 +0000
Message-ID: <553976.c5331859901@nixpkgs.nixlore.dev>
In-Reply-To: <553976@nixpkgs.nixlore.dev>
References: <553976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553976#issuecomment-5331859901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if scp or gssapi support even needs to be in curl, but that is another topic, for minimal they can be off.

Regarding http2 I am not sure if we should turn that off. It could well be that we find some server or CDN offering that does not support HTTP 1.1. Also I am not sure how big the slowdown will be.

From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyk: 3.44.0 -> 3.45.0
Date: Fri, 19 Dec 2025 03:57:33 +0000
Message-ID: <466858.c3673383713@nixpkgs.nixlore.dev>
In-Reply-To: <466858@nixpkgs.nixlore.dev>
References: <466858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466858#issuecomment-3673383713
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where is the actual upgrade?

It's in version.json. I needed to also get rid of the custom JDK because it's broken on 25.11, and I also wanted to upgrade the SOAP deps, hence the new Maven stuff.

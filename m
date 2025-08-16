From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recursiveGetAttrsetWithJqPrefix: fix top level values
Date: Sat, 16 Aug 2025 12:20:50 +0000
Message-ID: <434171.c3193634209@nixpkgs.nixlore.dev>
In-Reply-To: <434171@nixpkgs.nixlore.dev>
References: <434171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434171#issuecomment-3193634209
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea was more about feature completeness and having less surprise.  There's no documentation saying that top level secret is not supported so we should properly implement it.  Also the implementation is simple enough that there isn't any reason not to support this use case.

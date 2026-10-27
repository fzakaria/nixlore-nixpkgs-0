From: "Tarinaky" <Tarinaky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lycheeslicer: 7.6.6 -> 8.0.3
Date: Tue, 27 Oct 2026 19:28:30 +0000
Message-ID: <571796.r5673054325@nixpkgs.nixlore.dev>
In-Reply-To: <571796@nixpkgs.nixlore.dev>
References: <571796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571796#pullrequestreview-5673054325
X-GitHub-Login: Tarinaky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am very much not comfortable accepting this C shim. I'd like to know other options were explored.

The code as written also seems quite obtuse and in the current environment of security I am concerned that it's not easily auditable to make sure it's not a back door or something.

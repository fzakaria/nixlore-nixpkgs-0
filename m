From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libxml2: 2.14.6 -> 2.15.0
Date: Fri, 03 Oct 2025 08:55:59 +0000
Message-ID: <444599.c3364852762@nixpkgs.nixlore.dev>
In-Reply-To: <444599@nixpkgs.nixlore.dev>
References: <444599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444599#issuecomment-3364852762
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, i have dug through libxml2 and librsvg, and conclude: the `too_many_elements` fail is just a case of a different error being thrown, this is *not* a security-critical regression.

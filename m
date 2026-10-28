From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-bin: generate cacerts from cacert
Date: Wed, 28 Oct 2026 10:30:27 +0000
Message-ID: <577094.r5681197325@nixpkgs.nixlore.dev>
In-Reply-To: <577094@nixpkgs.nixlore.dev>
References: <577094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577094#pullrequestreview-5681197325
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

- `nixpkgs-review` builds `temurin-bin*` and `temurin-jre-bin*` but not `semeru-bin*` nor `openjdk` as expected.
- `lib/security/cacerts` is different to the file from `master` branch.
- `bin/java -version` and `bin/javac -version` works.

Reviewed-by: taku0 <taku0@users.noreply.github.com>

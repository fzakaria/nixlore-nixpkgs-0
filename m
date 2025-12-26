From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] unzip: fix patches urls
Date: Fri, 26 Dec 2025 18:42:21 +0000
Message-ID: <474396.patch.853ddb4b6dd9@nixpkgs.nixlore.dev>
In-Reply-To: <474396@nixpkgs.nixlore.dev>
References: <474396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474396/commits/853ddb4b6dd9a5840133e47a4ee16de211de82ae
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These urls no longer work and the builtins fetchurl does not try using
the others.

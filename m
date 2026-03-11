From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-oneapi.base: fix failing build
Date: Wed, 11 Mar 2026 05:03:59 +0000
Message-ID: <498719.c4036454428@nixpkgs.nixlore.dev>
In-Reply-To: <498719@nixpkgs.nixlore.dev>
References: <498719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498719#issuecomment-4036454428
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, trying to run this with `nixpkgs-review-gha` will fail with `bwrap: setting up uid map: Permission denied` because of GitHub CIs permissions/containerization

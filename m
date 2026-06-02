From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] R updates
Date: Tue, 02 Jun 2026 07:08:40 +0000
Message-ID: <523821.r4407364475@nixpkgs.nixlore.dev>
In-Reply-To: <523821@nixpkgs.nixlore.dev>
References: <523821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523821#pullrequestreview-4407364475
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Things seem to work as well as before. Some Bioconductor packages fail, but they also do on their build infra (retired dependencies, outdated packages). Only a few more could be fixed. The only major package that is still breaking is arrow. However, this will need a major upgrade of arrow-cpp. See: https://github.com/NixOS/nixpkgs/pull/524340

Good to go for me.

Reviewed-by: Kupac <Kupac@users.noreply.github.com>

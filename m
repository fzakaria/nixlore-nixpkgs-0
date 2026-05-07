From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] nextcloud{32,33}Apps: add oidc, update all
Date: Thu, 07 May 2026 11:29:17 +0000
Message-ID: <517585.c4396703838@nixpkgs.nixlore.dev>
In-Reply-To: <517585@nixpkgs.nixlore.dev>
References: <517585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517585#issuecomment-4396703838
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but `32.json` and `33.json` haven't been updated. And when adding oidc, there has to be at least one entry for oidc in the json files, right?

32.json and 33.json already contains the oidc definition because some other backport added it without updating the nextcloud-app.json

From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule: default to 1.27
Date: Thu, 08 Oct 2026 21:01:18 +0000
Message-ID: <570062.c6068973967@nixpkgs.nixlore.dev>
In-Reply-To: <570062@nixpkgs.nixlore.dev>
References: <570062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570062#issuecomment-6068973967
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you wait three or so hours, ci (https://github.com/NixOS/nixpkgs/actions/workflows/periodic-merge-6h.yml) will automatically merge master → staging-next → staging, and then you can base this pr off of the staging-next/staging merge base while still getting go 1.27.2. that should minimize rebuilds for testing while still getting up-to-date stuff.

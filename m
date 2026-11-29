From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonSchemaCatalogs.tests: hide from search
Date: Sun, 29 Nov 2026 15:31:45 +0000
Message-ID: <594789.c7258160903@nixpkgs.nixlore.dev>
In-Reply-To: <594789@nixpkgs.nixlore.dev>
References: <594789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594789#issuecomment-7258160903
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unsure how to test this 

Clone nixos-search, run a elastic instance using the vm and use flake-info to pull in your nixpkgs, then build the frontend and host it via the locally tested ES.

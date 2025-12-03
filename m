From: "higebu" <higebu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobgpd: 3.37.0 -> 4.0.0
Date: Wed, 03 Dec 2025 05:45:36 +0000
Message-ID: <458019.c3605191885@nixpkgs.nixlore.dev>
In-Reply-To: <458019@nixpkgs.nixlore.dev>
References: <458019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458019#issuecomment-3605191885
X-GitHub-Login: higebu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The passthru.tests failure is due to an incompatibility between gobgpd 4.0.0 and gobgp CLI 3.37.0. This will be resolved once the CLI is updated to 4.0.0.
https://github.com/NixOS/nixpkgs/pull/458015

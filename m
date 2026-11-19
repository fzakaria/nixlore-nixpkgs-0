From: "GUIpsp" <GUIpsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-bin-17: update for CVE-2026-114938
Date: Thu, 19 Nov 2026 12:06:36 +0000
Message-ID: <590084.c7008602690@nixpkgs.nixlore.dev>
In-Reply-To: <590084@nixpkgs.nixlore.dev>
References: <590084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590084#issuecomment-7008602690
X-GitHub-Login: GUIpsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick note that neither here nor there: A large part of these rebuilds is from openjdk using temurin as a bootstrap I believe.

Technically, you shouldn't need to rebuild openjdk every single time a new temurin release comes out, but I'm not sure if this is possible or desirable within nix's constraints.

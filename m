From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows: remove owner app
Date: Thu, 06 Nov 2025 14:51:05 +0000
Message-ID: <459115.c3497622402@nixpkgs.nixlore.dev>
In-Reply-To: <459115@nixpkgs.nixlore.dev>
References: <459115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459115#issuecomment-3497622402
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I liked the encapsulation of permissions we had, before the `nixpkgs-ci` app was given owner permissions (from a security perspective).

To be clear the permissions that the owner app had in addition to nixpkgs-ci were purely read-only and only for the team members lists. Everything critical, the nixpkgs-ci app already had.

From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add uki support
Date: Wed, 17 Dec 2025 14:13:17 +0000
Message-ID: <471408.c3665550364@nixpkgs.nixlore.dev>
In-Reply-To: <471408@nixpkgs.nixlore.dev>
References: <471408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471408#issuecomment-3665550364
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking about splitting useUki into useUki and buildUki.

useUki would set whether the current generation should have the bootspec extension to signify it should be built as a UKI.
buildUki woud specify whether any UKIs are actually built.

Also maybe a alwaysBuildWithUki option, that makes all generations have UKI.

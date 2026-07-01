From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: add matscipy (build failing)
Date: Wed, 01 Jul 2026 09:27:24 +0000
Message-ID: <433184.c4852703482@nixpkgs.nixlore.dev>
In-Reply-To: <433184@nixpkgs.nixlore.dev>
References: <433184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433184#issuecomment-4852703482
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package was added in #530757. They solved the version problem by replacing the call to `get_version_from_git` with a value based on `finalAttrs.version`

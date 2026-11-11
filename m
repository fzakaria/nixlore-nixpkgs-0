From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pythonMetadataCheckHook: also check applications and non-pyproject packages
Date: Wed, 11 Nov 2026 21:45:44 +0000
Message-ID: <586294.r5865702336@nixpkgs.nixlore.dev>
In-Reply-To: <586294@nixpkgs.nixlore.dev>
References: <586294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586294#pullrequestreview-5865702336
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the appeal for applications, but is this worth it for non-pyproject packages?

> METADATA is unlikely to be correct if pyproject is false or null.

Did anything change on that end? For example, I expect this to break ~all GNOME-related Python-based packages.

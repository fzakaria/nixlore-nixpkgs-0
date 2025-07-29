From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.esbenp.prettier-vscode: don't block local module
Date: Tue, 29 Jul 2025 05:15:58 +0000
Message-ID: <429239.c3130724234@nixpkgs.nixlore.dev>
In-Reply-To: <429239@nixpkgs.nixlore.dev>
References: <429239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429239#issuecomment-3130724234
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution, but I have to give a strong “no” on this one.

This approach doesn’t align with how things are expected to work in nixpkgs. Extensions must work out of the box without requiring additional configuration. Merging this PR would likely break the setup for many users.

If you need to override the default behaviour, the recommended way is to use a project-specific `.vscode/settings.json` and point it to your local prettier path there. That way, your setup remains customisable without impacting others.

From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inngest: init at 1.11.2
Date: Fri, 01 Aug 2025 11:56:49 +0000
Message-ID: <430097.r3078941645@nixpkgs.nixlore.dev>
In-Reply-To: <430097@nixpkgs.nixlore.dev>
References: <430097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430097#pullrequestreview-3078941645
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

Adds the Inngest CLI version 1.11.2, a development tool for building and testing durable workflows locally and self-hosting Inngest services.

- Introduces a new package for the Inngest CLI built with Go
- Integrates the package into the nixpkgs ecosystem with proper licensing and metadata
- Provides update automation through nix-update-script

### Reviewed Changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Adds the inngest package to the top-level package set |
| pkgs/development/tools/misc/inngest/default.nix | Defines the complete package derivation for the Inngest CLI |

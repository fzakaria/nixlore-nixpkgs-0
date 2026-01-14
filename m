From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/keycloak: database isn't locally created when host set to a unix path
Date: Wed, 14 Jan 2026 06:47:47 +0000
Message-ID: <479508.c3748054145@nixpkgs.nixlore.dev>
In-Reply-To: <479508@nixpkgs.nixlore.dev>
References: <479508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479508#issuecomment-3748054145
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was intentionally not implemented in the PR that added support for Unix socket auth. It's going to be added along with the change that makes socket auth the default for locally created databases. I'm planning on working on this soon

See https://github.com/NixOS/nixpkgs/pull/472219#pullrequestreview-3647209123 for context

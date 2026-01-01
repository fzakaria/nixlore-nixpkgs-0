From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygame-ce: 2.5.5 -> 2.5.6
Date: Thu, 01 Jan 2026 17:17:57 +0000
Message-ID: <459826.c3703919656@nixpkgs.nixlore.dev>
In-Reply-To: <459826@nixpkgs.nixlore.dev>
References: <459826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459826#issuecomment-3703919656
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcin-serwin this is caused by the dependencies being listed within the pyproject.toml as `build-system.requires` instead of `project.dependencies`

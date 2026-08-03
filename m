From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.leanprover.lean4: build from source, bundle elan
Date: Mon, 03 Aug 2026 19:08:04 +0000
Message-ID: <548832.r4847703858@nixpkgs.nixlore.dev>
In-Reply-To: <548832@nixpkgs.nixlore.dev>
References: <548832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548832#pullrequestreview-4847703858
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the goal is to point it to nixpkgs' `elan`, is building from source really required? Can't this just patch a manifest (kinda like [this](https://github.com/NixOS/nixpkgs/pull/529696/changes#diff-9dbc031a6cdd69ea34faa99c6196e837dd552e8638254e1536c8be8c8c594987R30))?

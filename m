From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: 0.21.6 -> 0.24.0
Date: Sat, 05 Dec 2026 09:28:55 +0000
Message-ID: <590449.c7435677883@nixpkgs.nixlore.dev>
In-Reply-To: <590449@nixpkgs.nixlore.dev>
References: <590449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590449#issuecomment-7435677883
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gradle still requires sandboxing turned off on darwin (known limitation). Since Hydra builds packages without sandboxing on darwin, this is fine for now.
